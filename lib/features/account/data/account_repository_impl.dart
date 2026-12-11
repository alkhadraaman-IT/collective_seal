import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';

import '../../../core/auth/session_coordinator.dart';
import '../../../core/errors/failure.dart';
import '../../../core/utils/app_logger.dart';
import '../domain/account_profile.dart';
import '../domain/account_use_cases.dart';
import 'account_local_data_source.dart';
import 'account_remote_data_source.dart';

class AccountRepositoryImpl implements AccountRepository {
  AccountRepositoryImpl(this._local, this._remote, this._flush, this._sessions);

  final AccountLocalDataSource _local;
  final AccountRemoteDataSource? _remote;
  final Future<void> Function(SessionToken session) _flush;
  final SessionCoordinator _sessions;
  ({Object token, SessionToken session})? _confirmation;
  static const _accountChanged = Failure('تغيّر الحساب. حاول مجددًا.');

  @override
  Stream<Either<Failure, AccountProfile>> watch() {
    final remote = _remote;
    if (remote == null) {
      return Stream.value(left(const Failure('اتصال الحساب غير متاح.')));
    }
    return Stream.multi((output) {
      var generation = 0;
      String? activeUid;
      StreamSubscription<String?>? cached;
      final sessions = _sessions.sessions.listen(
        (token) {
          final session = remote.current;
          final version = ++generation;
          final switched = activeUid != null && activeUid != session?.uid;
          activeUid = token?.uid;
          unawaited(cached?.cancel());
          if (session == null || token == null || session.uid != token.uid) {
            output.add(right(const AccountProfile()));
            return;
          }
          if (switched) output.add(right(AccountProfile(email: session.email)));

          bool isCurrent() =>
              generation == version &&
              _sessions.allows(token, 'Account profile result');
          String? name;
          var cacheReady = false;
          var isOffline = false;
          var refreshed = false;
          var failed = false;
          void publish() {
            if (isCurrent() &&
                !failed &&
                (name != null || refreshed || cacheReady && isOffline)) {
              output.add(
                right(
                  AccountProfile(
                    name: name,
                    email: session.email,
                    isOffline: isOffline,
                  ),
                ),
              );
            }
          }

          cached = _local
              .watchName(session.uid)
              .listen(
                (value) {
                  name = value;
                  cacheReady = true;
                  publish();
                },
                onError: (Object _) {
                  if (isCurrent()) {
                    output.add(
                      left(const Failure('تعذّر قراءة بيانات الحساب.')),
                    );
                  }
                },
              );

          unawaited(() async {
            try {
              final serverName = await remote.fetchName(session.uid);
              await _local.cacheName(session.uid, serverName, isCurrent);
              name = serverName;
              refreshed = true;
              publish();
            } on Exception catch (error) {
              if (!isCurrent()) return;
              if (error is TimeoutException ||
                  error is FirebaseException &&
                      const {
                        'unavailable',
                        'deadline-exceeded',
                        'network-request-failed',
                      }.contains(error.code)) {
                isOffline = true;
                publish();
              } else {
                failed = true;
                output.add(left(const Failure('تعذّر تحديث بيانات الحساب.')));
              }
            }
          }());
        },
        onError: (Object _) {
          generation++;
          unawaited(cached?.cancel());
          output.add(left(const Failure('تعذّر فتح جلسة الحساب.')));
        },
      );
      output.onCancel = () async {
        generation++;
        await sessions.cancel();
        await cached?.cancel();
      };
    });
  }

  @override
  Future<Either<Failure, AccountSignOut>> signOut({
    Object? confirmation,
  }) async {
    final remote = _remote;
    final session = _sessions.capture(remote?.current?.uid, 'Account sign-out');
    if (confirmation != null &&
        (!identical(confirmation, _confirmation?.token) ||
            !identical(session, _confirmation?.session))) {
      AppLogger.log(
        'AccountRepositoryImpl: ignored stale sign-out confirmation',
      );
      return left(_accountChanged);
    }
    if (!_sessions.beginSignOut()) {
      return left(const Failure('تسجيل الخروج قيد التنفيذ.'));
    }
    _confirmation = null;
    var authStarted = false;
    String? recordedUid;
    try {
      final cleanupUid = _sessions.cleanupUid;
      if (cleanupUid != null) {
        await _completeCleanup(cleanupUid);
        if (remote?.current == null) return right(AccountSignOut.signedOut);
        throw _accountChanged;
      }
      if (remote == null || remote.current == null) {
        if (session != null) throw _accountChanged;
        return right(AccountSignOut.signedOut);
      }
      if (session == null) throw _accountChanged;
      final check = await _local.db.transaction(() async {
        if (!_sessions.sameSession(session)) throw _accountChanged;
        final hasPending =
            confirmation == null && await _local.hasPending(session.uid);
        if (!_sessions.sameSession(session)) throw _accountChanged;
        if (hasPending) return true;
        // Commit the record before calling Auth so startup can recover if the
        // process exits between Auth sign-out and the Drift commit.
        await _local.recordCleanup(session.uid);
        return false;
      });
      if (check) {
        final token = Object();
        _confirmation = (token: token, session: session);
        return right(AccountSignOut.confirmationRequired(token));
      }
      recordedUid = session.uid;
      final departing = _sessions.invalidateForSignOut(session);
      await _local.db.transaction(() async {
        if (!_sessions.sameSession(departing)) throw _accountChanged;
        await _local.clear(departing.uid);
        if (!_sessions.sameSession(departing)) throw _accountChanged;
        authStarted = true;
        await remote.signOut();
        if (remote.current?.uid == departing.uid) {
          throw const Failure('تعذّر تسجيل الخروج. حاول مجددًا.');
        }
        await _local.forgetCleanup(departing.uid);
      });
      return right(AccountSignOut.signedOut);
    } on Failure catch (failure) {
      await _recoverFailure(recordedUid, authStarted);
      return left(failure);
    } on Exception {
      await _recoverFailure(recordedUid, authStarted);
      AppLogger.log('AccountRepositoryImpl.signOut: failed');
      return left(const Failure('تعذّر تسجيل الخروج. حاول مجددًا.'));
    } finally {
      _sessions.endSignOut();
    }
  }

  Future<void> recoverPendingSignOut() async {
    final remote = _remote;
    if (remote == null) return;
    try {
      final uid = await _local.pendingCleanup();
      if (uid == null) return;
      if (remote.current?.uid == uid) {
        await _local.forgetCleanup(uid);
      } else {
        _sessions.requireCleanup(uid);
        await _completeCleanup(uid);
      }
    } on Exception {
      AppLogger.log('AccountRepositoryImpl: pending cleanup deferred');
    }
  }

  Future<void> _completeCleanup(String uid) async {
    await _local.db.transaction(() async {
      await _local.clear(uid);
      await _local.forgetCleanup(uid);
    });
    _sessions.finishCleanup();
  }

  Future<void> _recoverFailure(String? uid, bool authStarted) async {
    if (uid == null) return;
    if (authStarted && _remote?.current?.uid != uid) {
      _sessions.requireCleanup(uid);
      return;
    }
    try {
      await _local.forgetCleanup(uid);
    } on Exception {
      AppLogger.log('AccountRepositoryImpl: cleanup record removal deferred');
    }
  }

  @override
  Future<void> retrySync() async {
    if (_sessions.cleanupUid != null) {
      await signOut();
      return;
    }
    final session = _sessions.capture(_remote?.current?.uid, 'Account retry');
    if (session == null) return;
    try {
      await _flush(session);
    } on Exception {
      AppLogger.log('AccountRepositoryImpl.retrySync: deferred');
    }
  }
}

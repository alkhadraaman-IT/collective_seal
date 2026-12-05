import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';

import '../../../core/errors/failure.dart';
import '../../../core/utils/app_logger.dart';
import '../domain/account_profile.dart';
import '../domain/account_use_cases.dart';
import 'account_local_data_source.dart';
import 'account_remote_data_source.dart';

class AccountRepositoryImpl implements AccountRepository {
  const AccountRepositoryImpl(this._local, this._remote, this._flush);

  final AccountLocalDataSource _local;
  final AccountRemoteDataSource? _remote;
  final Future<void> Function(String uid) _flush;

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
      final sessions = remote.sessions.listen(
        (session) {
          final version = ++generation;
          final switched = activeUid != null && activeUid != session?.uid;
          activeUid = session?.uid;
          unawaited(cached?.cancel());
          if (session == null) {
            output.add(right(const AccountProfile()));
            return;
          }
          if (switched) output.add(right(AccountProfile(email: session.email)));

          bool isCurrent() =>
              generation == version && remote.current?.uid == session.uid;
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
    required bool discardPending,
  }) async {
    final remote = _remote;
    final uid = remote?.current?.uid;
    if (remote == null || uid == null) return right(AccountSignOut.signedOut);

    try {
      final result = await _local.db.transaction(() async {
        if (remote.current?.uid != uid) {
          throw const Failure('تغيّر الحساب. حاول مجددًا.');
        }
        if (!discardPending && await _local.hasPending(uid)) {
          return AccountSignOut.confirmationRequired;
        }
        await _local.clear(uid);
        if (remote.current?.uid != uid) {
          throw const Failure('تغيّر الحساب. حاول مجددًا.');
        }
        await remote.signOut();
        return AccountSignOut.signedOut;
      });
      return right(result);
    } on Failure catch (failure) {
      return left(failure);
    } on Exception {
      AppLogger.log('AccountRepositoryImpl.signOut: failed');
      return left(const Failure('تعذّر تسجيل الخروج. حاول مجددًا.'));
    }
  }

  @override
  Future<void> retrySync() async {
    final uid = _remote?.current?.uid;
    if (uid == null) return;
    try {
      await _flush(uid);
    } on Exception {
      AppLogger.log('AccountRepositoryImpl.retrySync: deferred');
    }
  }
}

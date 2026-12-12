import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';

import '../../../core/auth/session_coordinator.dart';
import '../../../core/errors/failure.dart';
import '../domain/home_state.dart';
import '../domain/home_use_cases.dart';
import 'home_local_data_source.dart';
import 'home_local_snapshot.dart';
import 'home_remote_data_source.dart';
import 'home_sync.dart';
import 'home_watch.dart';

class HomeRepositoryImpl implements HomeRepository {
  HomeRepositoryImpl(
    this._local,
    this._remote,
    this._sessions, {
    DateTime Function()? clock,
    Future<void> Function(SessionToken)? flushHelp,
  }) : _clock = clock ?? DateTime.now,
       _sync = _remote == null
           ? null
           : HomeSync(_local, _remote, _sessions, flushHelp: flushHelp);

  final HomeLocalDataSource _local;
  final HomeRemoteDataSource? _remote;
  final SessionCoordinator _sessions;
  final DateTime Function() _clock;
  final HomeSync? _sync;

  Future<void> syncPending(SessionToken session) async =>
      _sync?.submit(session);

  @override
  Stream<Either<Failure, HomeState>> watch() {
    final remote = _remote;
    final sync = _sync;
    if (remote == null || sync == null) {
      return Stream.value(right(const HomeState(isOffline: true)));
    }
    return Stream.multi((output) {
      StreamSubscription<Either<Failure, HomeState>>? active;
      var generation = 0;
      final accounts = _sessions.sessions.listen(
        (session) {
          final switchedAccount = generation > 0;
          final version = ++generation;
          unawaited(active?.cancel());
          if (session == null) {
            output.add(right(const HomeState()));
            return;
          }
          if (switchedAccount) output.add(right(const HomeState()));
          bool isCurrent() => _sessions.allows(session, 'Home watch result');
          active = HomeWatch(HomeLocalSnapshot(_local.db), sync, _clock)
              .watch(session, isCurrent)
              .listen((state) {
                if (version == generation && isCurrent()) {
                  output.add(state);
                }
              });
        },
        onError: (Object _) {
          generation++;
          unawaited(active?.cancel());
          output.add(left(const Failure('تعذّر قراءة بيانات الحساب.')));
        },
      );
      output.onCancel = () async {
        generation++;
        await accounts.cancel();
        await active?.cancel();
      };
    });
  }

  @override
  Future<Either<Failure, Unit>> markRead(
    String khatmaId,
    int expectedCycle,
    String expectedUid, {
    int? volunteerSlot,
  }) async {
    final uid = _remote?.uid;
    if (uid == null) return left(const Failure('سجّل الدخول لتسجيل القراءة.'));
    if (uid != expectedUid) {
      return left(const Failure('تغيّر الحساب. حاول مجددًا.'));
    }
    final session = _sessions.capture(uid, 'Home mark reading');
    if (session == null) {
      return left(const Failure('تغيّر الحساب. حاول مجددًا.'));
    }
    bool isCurrent() =>
        _sessions.allows(session, 'Home save reading transaction');
    try {
      await _local.saveReading(
        uid,
        khatmaId,
        expectedCycle,
        _clock(),
        isCurrent: isCurrent,
        volunteerSlot: volunteerSlot,
      );
      if (!_sessions.sameSession(session)) {
        return left(const Failure('تغيّر الحساب. حاول مجددًا.'));
      }
      unawaited(_sync?.submit(session));
      return right(unit);
    } on Failure catch (failure) {
      return left(failure);
    } on Exception {
      return left(const Failure('تعذّر حفظ القراءة على هذا الجهاز.'));
    }
  }

  @override
  Future<Either<Failure, Unit>> claimVacancy(
    String khatmaId,
    int expectedCycle,
    String expectedUid,
    int slot,
  ) async {
    final remote = _remote;
    final sync = _sync;
    final session = _sessions.capture(expectedUid, 'Volunteer claim');
    if (session == null) {
      return left(const Failure('تغيّر الحساب. حاول مجددًا.'));
    }
    if (remote is! VolunteerRemoteDataSource || sync == null) {
      return left(_claimOffline);
    }
    try {
      await sync.claimVacancy(
        remote as VolunteerRemoteDataSource,
        session,
        khatmaId,
        expectedCycle,
        slot,
        _clock,
      );
      return right(unit);
    } on Failure catch (failure) {
      unawaited(sync.refresh(session, _clock()));
      return left(failure);
    } on StaleSession {
      return left(const Failure('تغيّر الحساب. حاول مجددًا.'));
    } on FirebaseException catch (error) {
      return left(isHomeOffline(error) ? _claimOffline : _claimFailed);
    } on Exception {
      return left(_claimFailed);
    }
  }

  static const _claimOffline = Failure('يلزم الاتصال بالإنترنت للتطوع.');
  static const _claimFailed = Failure('تعذّر التطوع للقراءة. حاول مجددًا.');
}

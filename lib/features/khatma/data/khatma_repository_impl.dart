import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:uuid/uuid.dart';

import '../../../core/auth/session_coordinator.dart';
import '../../../core/errors/failure.dart';
import '../../../core/utils/app_logger.dart';
import '../domain/khatma.dart';
import '../domain/khatma_repository.dart';
import '../domain/khatma_schedule.dart';
import 'khatma_database.dart';
import 'khatma_local_data_source.dart';
import 'khatma_model.dart';
import 'khatma_remote_data_source.dart';
import 'khatma_sync_queue.dart';

class KhatmaRepositoryImpl implements KhatmaRepository {
  KhatmaRepositoryImpl(this._local, this._remote, this._sessions)
    : _queue = KhatmaSyncQueue(_local, _remote, _sessions);

  static const _mustSignIn = Failure('سجّل الدخول لإنشاء ختمة.');
  final KhatmaLocalDataSource _local;
  final KhatmaRemoteDataSource? _remote;
  final SessionCoordinator _sessions;
  Timer? _timer;
  StreamSubscription<SessionToken?>? _accountSubscription;
  final KhatmaSyncQueue _queue;

  void start() {
    final remote = _remote;
    if (remote == null || _timer != null) return;
    _accountSubscription = _sessions.sessions.listen((session) {
      if (session == null) return;
      unawaited(_warmProfile(remote, session));
      unawaited(syncPending(session));
    });
    _timer = Timer.periodic(const Duration(seconds: 15), (_) {
      unawaited(syncPending());
    });
  }

  Future<void> close() async {
    _timer?.cancel();
    await _accountSubscription?.cancel();
    await _queue.inProgress;
  }

  Future<void> _warmProfile(
    KhatmaRemoteDataSource remote,
    SessionToken session,
  ) async {
    try {
      _sessions.validate(session, 'Khatma profile request');
      await _local.cacheProfile(
        await remote.profile(session.uid, cached: false),
        isCurrent: () => _sessions.allows(session, 'Khatma profile cache'),
      );
    } on Exception {
      AppLogger.log('KhatmaRepositoryImpl: profile refresh deferred');
    }
  }

  Future<KhatmaProfile> _profile(
    KhatmaRemoteDataSource remote,
    SessionToken session,
  ) async {
    final uid = session.uid;
    final stored = await _local.findProfile(uid);
    _sessions.validate(session, 'Khatma creator profile');
    if (stored != null) return stored;
    late final KhatmaProfile profile;
    try {
      profile = await remote.profile(uid, cached: true);
    } on Exception {
      try {
        _sessions.validate(session, 'Khatma profile server fallback');
        profile = await remote.profile(uid, cached: false);
      } on Failure {
        rethrow;
      } on Exception {
        throw const Failure('اتصل بالإنترنت لتحميل بيانات حسابك لأول مرة.');
      }
    }
    await _local.cacheProfile(
      profile,
      isCurrent: () => _sessions.allows(session, 'Khatma local transaction'),
    );
    return profile;
  }

  @override
  Future<Either<Failure, Khatma>> create(
    KhatmaDraft draft,
    KhatmaSchedule schedule,
  ) async {
    final remote = _remote;
    if (remote == null) {
      return left(const Failure('إعداد اتصال التطبيق مطلوب.'));
    }
    final session = _sessions.capture(remote.uid, 'Khatma create');
    if (session == null) return left(_mustSignIn);
    final uid = session.uid;

    try {
      final creator = await _profile(remote, session);
      _sessions.validate(session, 'Khatma creation after profile read');
      if (creator.gender != draft.gender) return left(genderMismatch);
      final khatma = KhatmaModel(
        id: const Uuid().v4(),
        name: draft.name,
        type: draft.type,
        gender: draft.gender,
        adminId: uid,
        startDate: schedule.firstStartUtc,
        schedule: schedule,
        joinCode: const Uuid()
            .v4()
            .replaceAll('-', '')
            .substring(0, 12)
            .toUpperCase(),
      );
      await _local.create(
        khatma,
        creator,
        isCurrent: () => _sessions.allows(session, 'Khatma local transaction'),
      );
      if (!_sessions.sameSession(session)) {
        AppLogger.log('KhatmaRepositoryImpl: ignored a stale creation result');
        return left(_mustSignIn);
      }
      unawaited(syncPending(session));
      return right(khatma);
    } on StaleSession {
      return left(_mustSignIn);
    } on Failure catch (failure) {
      return left(failure);
    } on Exception {
      return left(
        const Failure('تعذّر حفظ الختمة على هذا الجهاز. حاول مجددًا.'),
      );
    }
  }

  @override
  Stream<Either<Failure, Khatma>> watch(String id) async* {
    final session = _sessions.capture(_remote?.uid, 'Khatma watch');
    if (session == null) {
      yield left(_mustSignIn);
      return;
    }
    try {
      await for (final khatma in _local.watch(id, session.uid)) {
        if (!_sessions.allows(session, 'Khatma watch result')) return;
        yield khatma == null
            ? left(const Failure('الختمة غير موجودة على هذا الجهاز.'))
            : right(khatma);
      }
    } on Exception {
      yield left(const Failure('تعذّر قراءة الختمة من هذا الجهاز.'));
    }
  }

  Future<void> syncPending([SessionToken? session]) async {
    session ??= _sessions.capture(_remote?.uid, 'Khatma periodic sync');
    if (session != null) await _queue.flush(session);
  }
}

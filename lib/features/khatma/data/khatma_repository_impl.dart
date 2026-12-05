import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:uuid/uuid.dart';

import '../../../core/errors/failure.dart';
import '../../../core/utils/app_logger.dart';
import '../domain/khatma.dart';
import '../domain/khatma_repository.dart';
import 'khatma_database.dart';
import 'khatma_local_data_source.dart';
import 'khatma_model.dart';
import 'khatma_remote_data_source.dart';
import 'khatma_sync_queue.dart';

class KhatmaRepositoryImpl implements KhatmaRepository {
  KhatmaRepositoryImpl(this._local, this._remote)
    : _queue = KhatmaSyncQueue(_local, _remote);

  static const _mustSignIn = Failure('سجّل الدخول لإنشاء ختمة.');
  final KhatmaLocalDataSource _local;
  final KhatmaRemoteDataSource? _remote;
  Timer? _timer;
  StreamSubscription<String?>? _accountSubscription;
  final KhatmaSyncQueue _queue;

  void start() {
    final remote = _remote;
    if (remote == null || _timer != null) return;
    _accountSubscription = remote.accountChanges.listen((uid) {
      if (uid == null) return;
      unawaited(_warmProfile(remote, uid));
      unawaited(syncPending());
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

  Future<void> _warmProfile(KhatmaRemoteDataSource remote, String uid) async {
    try {
      await _local.cacheProfile(
        await remote.profile(uid, cached: false),
        isCurrent: () => remote.uid == uid,
      );
    } on Exception {
      AppLogger.log('KhatmaRepositoryImpl: profile refresh deferred');
    }
  }

  Future<KhatmaProfile> _profile(
    KhatmaRemoteDataSource remote,
    String uid,
  ) async {
    final stored = await _local.findProfile(uid);
    if (stored != null) return stored;
    late final KhatmaProfile profile;
    try {
      profile = await remote.profile(uid, cached: true);
    } on Exception {
      try {
        profile = await remote.profile(uid, cached: false);
      } on Failure {
        rethrow;
      } on Exception {
        throw const Failure('اتصل بالإنترنت لتحميل بيانات حسابك لأول مرة.');
      }
    }
    await _local.cacheProfile(profile, isCurrent: () => remote.uid == uid);
    return profile;
  }

  @override
  Future<Either<Failure, Khatma>> create(KhatmaDraft draft) async {
    final remote = _remote;
    if (remote == null) {
      return left(const Failure('إعداد اتصال التطبيق مطلوب.'));
    }
    final uid = remote.uid;
    if (uid == null) return left(_mustSignIn);

    try {
      final creator = await _profile(remote, uid);
      if (remote.uid != uid) return left(_mustSignIn);
      if (creator.gender != draft.gender) return left(genderMismatch);
      final khatma = KhatmaModel(
        id: const Uuid().v4(),
        name: draft.name,
        type: draft.type,
        gender: draft.gender,
        adminId: uid,
        startDate: draft.startDate,
        joinCode: const Uuid()
            .v4()
            .replaceAll('-', '')
            .substring(0, 12)
            .toUpperCase(),
      );
      await _local.create(khatma, creator, isCurrent: () => remote.uid == uid);
      unawaited(syncPending());
      return right(khatma);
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
    final uid = _remote?.uid;
    if (uid == null) {
      yield left(_mustSignIn);
      return;
    }
    try {
      await for (final khatma in _local.watch(id, uid)) {
        yield khatma == null
            ? left(const Failure('الختمة غير موجودة على هذا الجهاز.'))
            : right(khatma);
      }
    } on Exception {
      yield left(const Failure('تعذّر قراءة الختمة من هذا الجهاز.'));
    }
  }

  Future<void> syncPending() => _queue.flush();
}

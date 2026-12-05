import 'package:firebase_core/firebase_core.dart';

import '../../../core/errors/failure.dart';
import '../../../core/utils/app_logger.dart';
import '../domain/khatma.dart';
import 'khatma_local_data_source.dart';
import 'khatma_remote_data_source.dart';

class KhatmaSyncQueue {
  KhatmaSyncQueue(this._local, this._remote);

  final KhatmaLocalDataSource _local;
  final KhatmaRemoteDataSource? _remote;
  Future<void>? _syncing;
  Future<void>? get inProgress => _syncing;

  Future<void> flush() => _syncing ??= _sync().whenComplete(() {
    _syncing = null;
  });

  Future<void> _sync() async {
    final remote = _remote;
    final uid = remote?.uid;
    if (remote == null || uid == null) return;
    try {
      for (final khatma in await _local.queued(uid)) {
        if (remote.uid != uid) return;
        try {
          await remote.create(khatma, await _local.creator(khatma));
          await _local.setSync(khatma.id, KhatmaSync.synced);
        } on Failure catch (failure) {
          await _local.setSync(
            khatma.id,
            KhatmaSync.rejected,
            error: failure.message,
          );
        } on FirebaseException catch (error) {
          if (error.code != 'permission-denied' || remote.uid != uid) return;
          await _local.setSync(
            khatma.id,
            KhatmaSync.rejected,
            error: 'رفض الخادم إنشاء الختمة. تحقّق من بيانات الحساب وصلاحياته.',
          );
        }
      }
    } on Exception {
      AppLogger.log('KhatmaRepositoryImpl: sync deferred');
    }
  }
}

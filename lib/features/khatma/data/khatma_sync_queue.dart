import 'package:firebase_core/firebase_core.dart';

import '../../../core/auth/session_coordinator.dart';
import '../../../core/errors/failure.dart';
import '../../../core/utils/app_logger.dart';
import '../domain/khatma.dart';
import 'khatma_local_data_source.dart';
import 'khatma_remote_data_source.dart';

class KhatmaSyncQueue {
  KhatmaSyncQueue(this._local, this._remote, this._sessions);

  final KhatmaLocalDataSource _local;
  final KhatmaRemoteDataSource? _remote;
  final SessionCoordinator _sessions;
  final _syncing = <SessionToken, Future<void>>{};

  Future<void> get inProgress => Future.wait(_syncing.values);

  Future<void> flush(SessionToken session) => _syncing.putIfAbsent(
    session,
    () => _sync(session).whenComplete(() {
      _syncing.remove(session);
    }),
  );

  Future<void> _sync(SessionToken session) async {
    final remote = _remote;
    if (remote == null) return;
    bool canAcknowledge() =>
        _sessions.allows(session, 'Khatma acknowledgement transaction');
    try {
      _sessions.validate(session, 'Khatma queue start');
      for (final khatma in await _local.queued(session.uid)) {
        _sessions.validate(session, 'Khatma creator lookup');
        final creator = await _local.creator(khatma, session.uid);
        _sessions.validate(session, 'Khatma create request');
        if (creator == null ||
            creator.uid != khatma.adminId ||
            creator.khatmaId != khatma.id) {
          AppLogger.log(
            'KhatmaSyncQueue: pending creation has no valid creator',
          );
          continue;
        }
        try {
          await remote.create(
            khatma,
            creator,
            validateSession: () =>
                _sessions.validate(session, 'Khatma Firestore transaction'),
          );
          await _local.setSync(
            khatma,
            KhatmaSync.synced,
            isCurrent: canAcknowledge,
          );
        } on Failure catch (failure) {
          await _local.setSync(
            khatma,
            KhatmaSync.rejected,
            isCurrent: canAcknowledge,
            error: failure.message,
          );
        } on FirebaseException catch (error) {
          if (!canAcknowledge() || error.code != 'permission-denied') return;
          await _local.setSync(
            khatma,
            KhatmaSync.rejected,
            isCurrent: canAcknowledge,
            error: 'رفض الخادم إنشاء الختمة. تحقّق من بيانات الحساب وصلاحياته.',
          );
        }
      }
    } on StaleSession {
      return;
    } on Exception {
      AppLogger.log('KhatmaSyncQueue: sync deferred');
    }
  }
}

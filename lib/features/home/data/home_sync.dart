import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/auth/session_coordinator.dart';
import '../../../core/utils/app_logger.dart';
import 'home_cache.dart';
import 'home_local_data_source.dart';
import 'home_remote_data_source.dart';

typedef HomeConnection = ({bool offline, String? error});

class HomeSync {
  HomeSync(this._local, this._remote, this._sessions)
    : _cache = HomeCache(_local.db);

  final HomeLocalDataSource _local;
  final HomeRemoteDataSource _remote;
  final SessionCoordinator _sessions;
  final HomeCache _cache;
  final _tails = <SessionToken, Future<void>>{};
  static const HomeConnection _idle = (offline: false, error: null);

  Future<HomeConnection> refresh(SessionToken session, DateTime now) =>
      _schedule(session, () async {
        try {
          _sessions.validate(session, 'Home refresh start');
          final known = await _cache.knownMemberships(session.uid);
          _sessions.validate(session, 'Home refresh request');
          final snapshot = await _remote.fetch(session, now);
          _sessions.validate(session, 'Home refresh result');
          await _cache.replace(
            session.uid,
            known,
            snapshot,
            isCurrent: () =>
                _sessions.allows(session, 'Home cache transaction'),
          );
          final synced = await _flush(session);
          return (offline: snapshot.offline || !synced, error: snapshot.error);
        } on StaleSession {
          return _idle;
        } on TimeoutException {
          return (offline: true, error: null);
        } on FirebaseException catch (error) {
          AppLogger.log('HomeSync.refresh: ${error.code}');
          if (isHomeOffline(error)) return (offline: true, error: null);
          return (offline: false, error: 'تعذّر تحديث الختمات من الخادم.');
        } on Exception {
          return (offline: false, error: 'تعذّر تحديث الختمات.');
        }
      });

  Future<void> submit(SessionToken session) => _schedule(session, () async {
    try {
      await _flush(session);
    } on StaleSession {
      return;
    } on Exception {
      AppLogger.log('HomeSync.submit: retry scheduled');
    }
  });

  Future<void> claimVacancy(
    VolunteerRemoteDataSource remote,
    SessionToken session,
    String khatmaId,
    int cycle,
    int slot,
    DateTime Function() clock,
  ) => _schedule(session, () async {
    _sessions.validate(session, 'Volunteer claim start');
    final assignment = await remote.claimVacancy(
      session,
      khatmaId,
      cycle,
      slot,
      clock,
    );
    final db = _local.db;
    await db.transaction(() async {
      _sessions.validate(session, 'Volunteer claim cache');
      await db.into(db.vacantAssignments).insertOnConflictUpdate(assignment);
    });
  });

  Future<T> _schedule<T>(SessionToken session, Future<T> Function() task) {
    final next = (_tails[session] ?? Future<void>.value()).then((_) => task());
    final tail = next.then<void>((_) {}, onError: (Object _, StackTrace _) {});
    _tails[session] = tail;
    unawaited(
      tail.whenComplete(() {
        if (identical(_tails[session], tail)) _tails.remove(session);
      }),
    );
    return next;
  }

  Future<bool> _flush(SessionToken session) async {
    _sessions.validate(session, 'Home reading queue start');
    bool canAcknowledge() =>
        _sessions.allows(session, 'Home reading acknowledgement');
    for (final reading in await _local.pending(session.uid)) {
      _sessions.validate(session, 'Home queued reading request');
      try {
        await _remote
            .syncReading(session, reading)
            .timeout(const Duration(seconds: 10));
        if (!canAcknowledge()) break;
        await _local.finish(reading, isCurrent: canAcknowledge);
      } on TimeoutException {
        return false;
      } on FirebaseException catch (error) {
        if (!canAcknowledge()) break;
        if (isHomeOffline(error)) return false;
        if (error.code == 'permission-denied' ||
            error.code == 'invalid-argument') {
          await _local.finish(
            reading,
            isCurrent: canAcknowledge,
            error: 'تعذّرت مزامنة القراءة لهذا المقعد.',
          );
        } else {
          rethrow;
        }
      }
    }
    return true;
  }
}

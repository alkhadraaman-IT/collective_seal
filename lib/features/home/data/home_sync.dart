import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/utils/app_logger.dart';
import 'home_cache.dart';
import 'home_local_data_source.dart';
import 'home_remote_data_source.dart';

typedef HomeConnection = ({bool offline, String? error});

class HomeSync {
  HomeSync(this._local, this._remote) : _cache = HomeCache(_local.db);

  final HomeLocalDataSource _local;
  final HomeRemoteDataSource _remote;
  final HomeCache _cache;
  Future<void> _tail = Future.value();

  Future<HomeConnection> refresh(String uid, DateTime now) =>
      _schedule(() async {
        if (_remote.uid != uid) return (offline: false, error: null);
        try {
          final known = await _cache.knownMemberships(uid);
          final groups = await _remote
              .fetch(uid, now)
              .timeout(const Duration(seconds: 8));
          await _cache.replace(
            uid,
            known,
            groups,
            isCurrent: () => _remote.uid == uid,
          );
          return (offline: !await _flush(uid), error: null);
        } on TimeoutException {
          return (offline: true, error: null);
        } on FirebaseException catch (error) {
          AppLogger.log('HomeSync.refresh: ${error.code}');
          if (_isOffline(error)) return (offline: true, error: null);
          return (offline: false, error: 'تعذّر تحديث الختمات من الخادم.');
        } on Exception {
          return (offline: false, error: 'تعذّر تحديث الختمات.');
        }
      });

  Future<void> submit(String uid) => _schedule(() async {
    try {
      await _flush(uid);
    } on Exception {
      AppLogger.log('HomeSync.submit: retry scheduled');
    }
  });

  Future<T> _schedule<T>(Future<T> Function() task) {
    final next = _tail.then((_) => task());
    _tail = next.then<void>((_) {}, onError: (Object _, StackTrace _) {});
    return next;
  }

  Future<bool> _flush(String uid) async {
    if (_remote.uid != uid) return true;
    for (final reading in await _local.pending(uid)) {
      if (_remote.uid != uid) break;
      try {
        await _remote.syncReading(reading).timeout(const Duration(seconds: 10));
        await _local.finish(reading);
      } on TimeoutException {
        return false;
      } on FirebaseException catch (error) {
        if (_isOffline(error)) return false;
        if (_remote.uid != uid) break;
        if (error.code == 'permission-denied' ||
            error.code == 'invalid-argument') {
          await _local.finish(
            reading,
            error: 'تعذّرت مزامنة القراءة لهذا المقعد.',
          );
        } else {
          rethrow;
        }
      }
    }
    return true;
  }

  static bool _isOffline(FirebaseException error) => const {
    'unavailable',
    'deadline-exceeded',
    'network-request-failed',
  }.contains(error.code);
}

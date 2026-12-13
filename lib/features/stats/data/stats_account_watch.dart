import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../../core/errors/failure.dart';
import '../domain/calculate_stats.dart';
import '../domain/stats_state.dart';
import 'stats_history_cache.dart';
import 'stats_local_data_source.dart';
import 'stats_remote_data_source.dart';

class StatsAccountWatch {
  const StatsAccountWatch(
    this._local,
    this._history,
    this._remote,
    this._timezone,
  );

  final StatsLocalDataSource _local;
  final StatsHistoryCache _history;
  final StatsRemoteDataSource _remote;
  final Future<tz.Location?> Function() _timezone;

  Stream<Either<Failure, StatsState>> watch(
    String uid,
    bool Function() sessionIsCurrent,
  ) => Stream.multi((output) {
    var stopped = false;
    var refreshing = false;
    var refreshed = false;
    var offline = false;
    String? error;
    StatsSnapshot? snapshot;
    final location = _timezone();

    bool isCurrent() => !stopped && sessionIsCurrent();

    Future<void> emit() async {
      final zone = await location;
      final data = snapshot;
      if (!isCurrent() || data == null) return;
      final history = data.history;
      final hasCache =
          history.complete ||
          history.readings.isNotEmpty ||
          history.assignments.isNotEmpty ||
          data.active > 0;
      if (!refreshed && !hasCache) return;
      if (error != null && !hasCache) {
        output.add(left(Failure(error!)));
        return;
      }
      output.add(
        right(
          calculateStats(
            assignments: history.assignments,
            readings: history.readings,
            active: data.active,
            now: DateTime.now(),
            location: zone,
            completeHistory: history.complete,
            offline: offline,
            refreshError: error,
          ),
        ),
      );
    }

    Future<void> refresh() async {
      if (refreshing || !isCurrent()) return;
      refreshing = true;
      try {
        final history = await _remote
            .fetch(uid)
            .timeout(const Duration(seconds: 12));
        await _history.cache(uid, history, isCurrent);
        snapshot = await _local.snapshot(uid, DateTime.now());
        offline = false;
        error = null;
      } on FirebaseException catch (failure) {
        offline =
            failure.code == 'unavailable' ||
            failure.code == 'deadline-exceeded';
        error = offline ? null : 'تعذّر الوصول إلى سجل الإحصاءات.';
      } on TimeoutException {
        offline = true;
        error = null;
      } on Exception {
        offline = false;
        error = 'تعذّرت مزامنة سجل الإحصاءات.';
      } finally {
        refreshed = true;
        refreshing = false;
        await emit();
      }
    }

    final changes = _local
        .watch(uid, DateTime.now)
        .listen(
          (data) {
            snapshot = data;
            unawaited(emit());
          },
          onError: (Object _) {
            if (isCurrent()) {
              output.add(left(const Failure('تعذّر فتح الإحصاءات المحفوظة.')));
            }
          },
        );
    final retry = Timer.periodic(
      const Duration(minutes: 1),
      (_) => unawaited(refresh()),
    );
    unawaited(refresh());
    output.onCancel = () {
      stopped = true;
      retry.cancel();
      return changes.cancel();
    };
  });
}

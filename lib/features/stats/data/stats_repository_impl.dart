import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../../core/auth/session_coordinator.dart';
import '../../../core/errors/failure.dart';
import '../domain/stats_state.dart';
import '../domain/stats_use_cases.dart';
import 'stats_account_watch.dart';
import 'stats_history_cache.dart';
import 'stats_local_data_source.dart';
import 'stats_remote_data_source.dart';

class StatsRepositoryImpl implements StatsRepository {
  const StatsRepositoryImpl(
    this._local,
    this._history,
    this._remote,
    this._timezone, {
    this.sessions,
  });

  final SessionCoordinator? sessions;
  final StatsLocalDataSource _local;
  final StatsHistoryCache _history;
  final StatsRemoteDataSource? _remote;
  final Future<tz.Location?> Function() _timezone;

  @override
  Stream<Either<Failure, StatsState>> watch() {
    final remote = _remote;
    if (remote == null) {
      return Stream.value(right(const StatsState(months: [], offline: true)));
    }
    return Stream.multi((output) {
      StreamSubscription<Either<Failure, StatsState>>? active;
      var generation = 0;
      final changes =
          sessions?.sessions.map((session) => (session?.uid, session)) ??
          remote.accounts.distinct().map((uid) => (uid, null));
      final accounts = changes.listen(
        (event) {
          final (uid, session) = event;
          bool isCurrent() => session == null
              ? remote.uid == uid
              : sessions!.allows(session, 'Stats account result');
          final version = ++generation;
          unawaited(active?.cancel());
          if (uid == null) {
            output.add(right(const StatsState(months: [], signedIn: false)));
          } else {
            if (version > 1) output.add(right(const StatsState(months: [])));
            active = StatsAccountWatch(_local, _history, remote, _timezone)
                .watch(uid, isCurrent)
                .listen((state) {
                  if (version == generation && isCurrent()) {
                    output.add(state);
                  }
                });
          }
        },
        onError: (Object _) {
          generation++;
          unawaited(active?.cancel());
          output.add(left(const Failure('تعذّر قراءة الحساب.')));
        },
      );
      output.onCancel = () async {
        generation++;
        await accounts.cancel();
        await active?.cancel();
      };
    });
  }
}

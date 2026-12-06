import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/di/injection_container.dart';
import '../../../core/utils/app_logger.dart';
import '../domain/stats_state.dart';
import '../domain/stats_use_cases.dart';

part 'stats_notifier.g.dart';

@riverpod
WatchStatsUseCase watchStatsUseCase(Ref ref) => services();

@riverpod
class Stats extends _$Stats {
  @override
  Stream<StatsState> build() {
    AppLogger.log('Stats: initialized');
    listenSelf((previous, next) {
      AppLogger.log(
        next.when(
          data: (data) => data.offline ? 'Stats: offline' : 'Stats: loaded',
          loading: () => 'Stats: loading',
          error: (_, _) => 'Stats: error',
        ),
      );
    });
    return ref
        .watch(watchStatsUseCaseProvider)()
        .map(
          (result) => result.fold((failure) => throw failure, (data) => data),
        );
  }
}

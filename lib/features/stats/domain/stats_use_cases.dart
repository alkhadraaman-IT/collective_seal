import 'package:dartz/dartz.dart';

import '../../../core/errors/failure.dart';
import '../../../core/utils/app_logger.dart';
import 'stats_state.dart';

abstract interface class StatsRepository {
  Stream<Either<Failure, StatsState>> watch();
}

class WatchStatsUseCase {
  const WatchStatsUseCase(this._repository);

  final StatsRepository _repository;

  Stream<Either<Failure, StatsState>> call() {
    AppLogger.log('🚀 Executing: WatchStatsUseCase');
    return _repository.watch();
  }
}

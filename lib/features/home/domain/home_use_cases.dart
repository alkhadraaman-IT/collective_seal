import 'package:dartz/dartz.dart';

import '../../../core/errors/failure.dart';
import '../../../core/utils/app_logger.dart';
import 'home_state.dart';

abstract interface class HomeRepository {
  Stream<Either<Failure, HomeState>> watch();
  Future<Either<Failure, Unit>> markRead(
    String khatmaId,
    int expectedCycle,
    String expectedUid, {
    int? volunteerSlot,
  });
  Future<Either<Failure, Unit>> claimVacancy(
    String khatmaId,
    int expectedCycle,
    String expectedUid,
    int slot,
  );
}

class WatchHomeUseCase {
  const WatchHomeUseCase(this._repository);

  final HomeRepository _repository;

  Stream<Either<Failure, HomeState>> call() {
    AppLogger.log('🚀 Executing: WatchHomeUseCase');
    return _repository.watch();
  }
}

class MarkReadingUseCase {
  const MarkReadingUseCase(this._repository);

  final HomeRepository _repository;

  Future<Either<Failure, Unit>> call(HomeKhatma khatma, {int? volunteerSlot}) {
    AppLogger.log('🚀 Executing: MarkReadingUseCase');
    return _repository.markRead(
      khatma.khatma.id,
      khatma.cycle.number,
      khatma.memberUid,
      volunteerSlot: volunteerSlot,
    );
  }
}

class ClaimVacancyUseCase {
  const ClaimVacancyUseCase(this._repository);

  final HomeRepository _repository;

  Future<Either<Failure, Unit>> call(HomeKhatma khatma, int slot) {
    AppLogger.log('ClaimVacancyUseCase: started');
    return _repository.claimVacancy(
      khatma.khatma.id,
      khatma.cycle.number,
      khatma.memberUid,
      slot,
    );
  }
}

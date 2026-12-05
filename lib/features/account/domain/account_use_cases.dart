import 'package:dartz/dartz.dart';

import '../../../core/errors/failure.dart';
import '../../../core/utils/app_logger.dart';
import 'account_profile.dart';

abstract interface class AccountRepository {
  Stream<Either<Failure, AccountProfile>> watch();
  Future<Either<Failure, AccountSignOut>> signOut({
    required bool discardPending,
  });
  Future<void> retrySync();
}

class WatchAccountUseCase {
  const WatchAccountUseCase(this._repository);
  final AccountRepository _repository;

  Stream<Either<Failure, AccountProfile>> call() {
    AppLogger.log('🚀 Executing: WatchAccountUseCase');
    return _repository.watch();
  }
}

class SignOutAccountUseCase {
  const SignOutAccountUseCase(this._repository);
  final AccountRepository _repository;

  Future<Either<Failure, AccountSignOut>> call({bool discardPending = false}) {
    AppLogger.log('🚀 Executing: SignOutAccountUseCase');
    return _repository.signOut(discardPending: discardPending);
  }
}

class RetryAccountSyncUseCase {
  const RetryAccountSyncUseCase(this._repository);
  final AccountRepository _repository;

  Future<void> call() {
    AppLogger.log('🚀 Executing: RetryAccountSyncUseCase');
    return _repository.retrySync();
  }
}

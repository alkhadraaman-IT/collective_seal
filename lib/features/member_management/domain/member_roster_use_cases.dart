import 'package:dartz/dartz.dart';

import '../../../core/errors/failure.dart';
import '../../../core/utils/app_logger.dart';
import 'member_roster.dart';

const rosterAccessDenied = Failure('إدارة الأعضاء متاحة لمسؤول الختمة فقط.');

abstract interface class MemberRosterRepository {
  Stream<String?> watchSession();
  Stream<Either<Failure, MemberRosterSnapshot?>> watch(
    RosterKey key,
    String query,
  );
  Future<Either<Failure, RosterConnection>> refresh(RosterKey key);
}

class WatchRosterSessionUseCase {
  const WatchRosterSessionUseCase(this._repository);
  final MemberRosterRepository _repository;

  Stream<String?> call() {
    AppLogger.log('🚀 Executing: WatchRosterSessionUseCase');
    return _repository.watchSession();
  }
}

class WatchMemberRosterUseCase {
  const WatchMemberRosterUseCase(this._repository);
  final MemberRosterRepository _repository;

  Stream<Either<Failure, MemberRosterSnapshot?>> call(
    RosterKey key,
    String query,
  ) {
    AppLogger.log('🚀 Executing: WatchMemberRosterUseCase');
    return _repository.watch(key, query);
  }
}

class RefreshMemberRosterUseCase {
  const RefreshMemberRosterUseCase(this._repository);
  final MemberRosterRepository _repository;

  Future<Either<Failure, RosterConnection>> call(RosterKey key) {
    AppLogger.log('🚀 Executing: RefreshMemberRosterUseCase');
    return _repository.refresh(key);
  }
}

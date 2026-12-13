import 'package:dartz/dartz.dart';

import '../../../core/errors/failure.dart';
import '../../../core/utils/app_logger.dart';
import 'wird_use_cases.dart';

enum HelpStatus { open, claimed, fulfilled, canceled, expired }

typedef HelpRequest = ({
  String assignmentId,
  int cycle,
  int juz,
  String requesterId,
  HelpStatus status,
  String? claimerId,
});
typedef HelpFeedEntry = ({HelpRequest request, String requesterName});
typedef HelpFeed = ({HelpStatus? ownStatus, List<HelpFeedEntry> entries});

abstract interface class HelpRequestsRepository {
  Stream<Either<Failure, HelpFeed?>> watch(WirdKey key);
  Future<Either<Failure, Unit>> request(WirdKey key, int juz, bool offline);
  Future<Either<Failure, Unit>> claim(WirdKey key, HelpRequest request);
  Future<Either<Failure, Unit>> fulfill(WirdKey key, HelpRequest request);
}

class WirdHelpUseCases {
  const WirdHelpUseCases(this._repository);

  final HelpRequestsRepository _repository;

  Stream<Either<Failure, HelpFeed?>> watch(WirdKey key) {
    AppLogger.log('WirdHelpUseCases: watch feed');
    return _repository.watch(key);
  }

  Future<Either<Failure, Unit>> request(WirdKey key, int juz, bool offline) {
    AppLogger.log('WirdHelpUseCases: request help');
    return _repository.request(key, juz, offline);
  }

  Future<Either<Failure, Unit>> claim(WirdKey key, HelpRequest request) {
    AppLogger.log('WirdHelpUseCases: claim help');
    return _repository.claim(key, request);
  }

  Future<Either<Failure, Unit>> fulfill(WirdKey key, HelpRequest request) {
    AppLogger.log('WirdHelpUseCases: fulfill help');
    return _repository.fulfill(key, request);
  }
}

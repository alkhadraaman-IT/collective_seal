import 'package:dartz/dartz.dart';

import '../../../core/errors/failure.dart';
import '../../../core/utils/app_logger.dart';

typedef WirdKey = ({String khatmaId, int cycle, String uid});
typedef WirdJournal = ({String note, bool helpPending});

abstract interface class WirdRepository {
  Stream<Either<Failure, WirdJournal>> watch(WirdKey key);
  Future<Either<Failure, Unit>> saveNote(WirdKey key, String note);
  Future<Either<Failure, Unit>> queueHelp(WirdKey key, int juz);
}

class WatchWirdJournalUseCase {
  const WatchWirdJournalUseCase(this.repository);
  final WirdRepository repository;

  Stream<Either<Failure, WirdJournal>> call(WirdKey key) {
    AppLogger.log('🚀 Executing: WatchWirdJournalUseCase');
    return repository.watch(key);
  }
}

class SaveWirdNoteUseCase {
  const SaveWirdNoteUseCase(this.repository);
  final WirdRepository repository;

  Future<Either<Failure, Unit>> call(WirdKey key, String note) {
    AppLogger.log('🚀 Executing: SaveWirdNoteUseCase');
    return repository.saveNote(key, note);
  }
}

class QueueWirdHelpUseCase {
  const QueueWirdHelpUseCase(this.repository);
  final WirdRepository repository;

  Future<Either<Failure, Unit>> call(WirdKey key, int juz) {
    AppLogger.log('🚀 Executing: QueueWirdHelpUseCase');
    return repository.queueHelp(key, juz);
  }
}

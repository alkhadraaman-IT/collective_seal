import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/di/injection_container.dart';
import '../../../core/errors/failure.dart';
import '../../../core/utils/app_logger.dart';
import '../../home/domain/home_state.dart';
import '../../home/domain/home_use_cases.dart';
import '../../home/presentation/home_notifier.dart';
import '../domain/wird_use_cases.dart';

part 'wird_notifier.g.dart';

@riverpod
class Wird extends _$Wird {
  @override
  Stream<WirdJournal> build(WirdKey key) {
    AppLogger.log('Wird: initialized');
    listenSelf(
      (previous, next) => AppLogger.log(
        next.when(
          data: (_) => 'Wird: loaded',
          error: (_, _) => 'Wird: error',
          loading: () => 'Wird: loading',
        ),
      ),
    );
    return services<WatchWirdJournalUseCase>()(key).map(
      (result) => result.fold((failure) => throw failure, (journal) => journal),
    );
  }

  Future<Failure?> saveNote(String note) async {
    final result = await services<SaveWirdNoteUseCase>()(key, note);
    return result.fold((failure) => failure, (_) => null);
  }

  Future<Failure?> queueHelp() async {
    final current = _currentAssignment();
    if (current == null || !current.canRead) return _assignmentChanged;
    final result = await services<QueueWirdHelpUseCase>()(
      key,
      current.cycle.juzFor(current.slot),
    );
    return result.fold((failure) => failure, (_) => null);
  }

  Future<Failure?> markRead() async {
    final current = _currentAssignment();
    if (current == null || !current.canRead) return _assignmentChanged;
    return ref
        .read(markReadingUseCaseProvider)(current)
        .then((result) => result.fold((failure) => failure, (_) => null));
  }

  Future<Failure?> claimVacancy(int slot) async {
    final current = _currentAssignment();
    if (current == null ||
        !current.volunteerAssignments.any(
          (row) => row.slot == slot && row.canClaim,
        )) {
      return _assignmentChanged;
    }
    final result = await services<ClaimVacancyUseCase>()(current, slot);
    return result.fold((failure) => failure, (_) => null);
  }

  Future<Failure?> markVolunteerRead(int slot) async {
    final current = _currentAssignment();
    if (current == null ||
        !current.volunteerAssignments.any(
          (row) => row.slot == slot && row.readerUid == key.uid && !row.isDone,
        )) {
      return _assignmentChanged;
    }
    final result = await ref.read(markReadingUseCaseProvider)(
      current,
      volunteerSlot: slot,
    );
    return result.fold((failure) => failure, (_) => null);
  }

  static const _assignmentChanged = Failure('تغيّر الورد. حاول مجددًا.');

  HomeKhatma? _currentAssignment() {
    final home = ref.read(homeProvider).asData?.value;
    if (home == null) return null;
    for (final card in home.khatmas) {
      if (card.khatma.id == key.khatmaId &&
          card.memberUid == key.uid &&
          card.cycle.number == key.cycle) {
        return card;
      }
    }
    return null;
  }
}

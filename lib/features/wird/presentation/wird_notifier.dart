import 'package:flutter_riverpod/flutter_riverpod.dart' show StreamProvider;
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/di/injection_container.dart';
import '../../../core/errors/failure.dart';
import '../../../core/utils/app_logger.dart';
import '../../home/domain/home_state.dart';
import '../../home/domain/home_use_cases.dart';
import '../../home/presentation/home_notifier.dart';
import '../domain/help_requests.dart';
import '../domain/wird_use_cases.dart';

part 'wird_notifier.g.dart';

final wirdHelpFeedProvider = StreamProvider.autoDispose
    .family<HelpFeed?, WirdKey>(
      (ref, key) => services<WirdHelpUseCases>()
          .watch(key)
          .map(
            (result) => result.fold((failure) => throw failure, (feed) => feed),
          ),
    );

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

  Future<Failure?> requestHelp() async {
    final current = _currentAssignment();
    if (current == null || !current.canRead) return _assignmentChanged;
    final result = await services<WirdHelpUseCases>().request(
      key,
      current.cycle.juzFor(current.slot),
      ref.read(homeProvider).asData!.value.isOffline,
    );
    return result.fold((failure) => failure, (_) => null);
  }

  Future<Failure?> claimHelp(HelpRequest request) async {
    if (_currentAssignment() == null) return _assignmentChanged;
    final result = await services<WirdHelpUseCases>().claim(key, request);
    return result.fold((failure) => failure, (_) => null);
  }

  Future<Failure?> fulfillHelp(HelpRequest request) async {
    if (_currentAssignment() == null) return _assignmentChanged;
    final result = await services<WirdHelpUseCases>().fulfill(key, request);
    return result.fold((failure) => failure, (_) {
      if (ref.mounted) ref.invalidate(homeProvider);
      return null;
    });
  }

  Future<Failure?> markRead() async {
    final current = _currentAssignment();
    if (current == null || !current.canRead) return _assignmentChanged;
    return ref.read(homeProvider.notifier).markRead(current);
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
    return ref
        .read(homeProvider.notifier)
        .markRead(current, volunteerSlot: slot);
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

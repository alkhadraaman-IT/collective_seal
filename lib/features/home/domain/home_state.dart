import 'package:equatable/equatable.dart';

import '../../dua/domain/dua_prompt.dart';
import '../../khatma/domain/khatma.dart';

import '../../khatma/domain/khatma_cycle.dart';

typedef HomeCycle = KhatmaCycle;

class VolunteerAssignment extends Equatable {
  const VolunteerAssignment({
    required this.slot,
    required this.juz,
    required this.readerUid,
    required this.isVacant,
    required this.isDone,
  });

  final int slot;
  final int juz;
  final String? readerUid;
  final bool isVacant;
  final bool isDone;

  bool get canClaim => isVacant && readerUid == null && !isDone;

  @override
  List<Object?> get props => [slot, juz, readerUid, isVacant, isDone];
}

class HomeKhatma extends Equatable {
  const HomeKhatma({
    required this.khatma,
    required this.cycle,
    required this.slot,
    required this.memberUid,
    required this.completedSlots,
    required this.isDone,
    required this.pendingSync,
    this.syncError,
    this.vacanciesKnown = false,
    this.volunteerAssignments = const [],
    this.duaTriggers = const {},
  });

  final Khatma khatma;
  final HomeCycle cycle;
  final int slot;
  final String memberUid;
  final int completedSlots;
  final bool isDone;
  final bool pendingSync;
  final String? syncError;
  final bool vacanciesKnown;
  final List<VolunteerAssignment> volunteerAssignments;
  final Set<DuaTrigger> duaTriggers;

  int get vacantSeats =>
      volunteerAssignments.where((row) => row.isVacant).length;
  int get displayedJuz => cycle.juzFor(slot, next: isDone);
  bool get canRead =>
      cycle.number > 0 &&
      !isDone &&
      khatma.sync != KhatmaSync.rejected &&
      !volunteerAssignments.any(
        (row) => row.slot == slot && row.readerUid != null,
      );

  @override
  List<Object?> get props => [
    khatma,
    cycle,
    slot,
    memberUid,
    completedSlots,
    isDone,
    pendingSync,
    syncError,
    vacanciesKnown,
    volunteerAssignments,
    duaTriggers,
  ];
}

class HomeState extends Equatable {
  const HomeState({
    this.name,
    this.khatmas = const [],
    this.isOffline = false,
    this.syncError,
  });

  final String? name;
  final List<HomeKhatma> khatmas;
  final bool isOffline;
  final String? syncError;

  @override
  List<Object?> get props => [name, khatmas, isOffline, syncError];
}

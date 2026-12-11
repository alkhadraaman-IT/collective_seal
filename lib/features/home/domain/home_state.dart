import 'package:equatable/equatable.dart';

import '../../khatma/domain/khatma.dart';

import '../../khatma/domain/khatma_cycle.dart';

typedef HomeCycle = KhatmaCycle;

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
  });

  final Khatma khatma;
  final HomeCycle cycle;
  final int slot;
  final String memberUid;
  final int completedSlots;
  final bool isDone;
  final bool pendingSync;
  final String? syncError;

  int get displayedJuz => cycle.juzFor(slot, next: isDone);
  bool get canRead =>
      cycle.number > 0 && !isDone && khatma.sync != KhatmaSync.rejected;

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

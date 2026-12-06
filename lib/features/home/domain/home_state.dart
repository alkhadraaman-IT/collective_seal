import 'package:equatable/equatable.dart';

import '../../khatma/domain/khatma.dart';

extension KhatmaCycleDuration on KhatmaType {
  Duration get cycleDuration => Duration(
    days: switch (this) {
      KhatmaType.daily => 1,
      KhatmaType.weekly => 7,
      KhatmaType.monthly => 30,
    },
  );
}

class HomeCycle extends Equatable {
  const HomeCycle(this.number, this.end, this.remaining);

  factory HomeCycle.at(Khatma khatma, DateTime now) =>
      HomeCycle.forSchedule(khatma.startDate, khatma.type, now);

  factory HomeCycle.forSchedule(
    DateTime startDate,
    KhatmaType type,
    DateTime now,
  ) {
    final elapsed = now.difference(startDate);
    final duration = type.cycleDuration;
    final number = elapsed.isNegative
        ? 0
        : elapsed.inMicroseconds ~/ duration.inMicroseconds + 1;
    final end = startDate.add(duration * number);
    return HomeCycle(number, end, end.difference(now));
  }

  final int number;
  final DateTime end;
  final Duration remaining;

  int juzFor(int slot, {bool next = false}) {
    final cycle = number == 0 ? 1 : number + (next ? 1 : 0);
    return (slot + cycle - 1) % Khatma.maxMembers + 1;
  }

  @override
  List<Object> get props => [number, end, remaining];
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

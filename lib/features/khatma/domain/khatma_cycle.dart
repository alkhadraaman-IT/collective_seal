import 'package:equatable/equatable.dart';

import 'khatma.dart';
import 'khatma_schedule.dart';

class KhatmaCycle extends Equatable {
  const KhatmaCycle(this.number, this.end, this.remaining);

  factory KhatmaCycle.at(Khatma khatma, DateTime now) =>
      KhatmaCycle.forSchedule(
        khatma.startDate,
        khatma.type,
        now,
        khatma.schedule,
      );

  factory KhatmaCycle.forSchedule(
    DateTime startDate,
    KhatmaType type,
    DateTime now, [
    KhatmaSchedule? schedule,
  ]) {
    if (schedule != null && type != KhatmaType.monthly) {
      final start = schedule.firstStartUtc;
      if (now.isBefore(start)) {
        return KhatmaCycle(0, start, start.difference(now));
      }
      final days = type.cycleDays;
      final elapsedDays = schedule
          .civilDate(now)
          .difference(schedule.anchorDate)
          .inDays;
      var index = elapsedDays < 0 ? 0 : elapsedDays ~/ days;
      while (index > 0 && now.isBefore(schedule.boundary(index, type))) {
        index--;
      }
      var end = schedule.boundary(index + 1, type);
      while (!now.isBefore(end)) {
        index++;
        end = schedule.boundary(index + 1, type);
      }
      return KhatmaCycle(index + 1, end, end.difference(now));
    }
    final start = schedule?.firstStartUtc ?? startDate;
    final elapsed = now.difference(start);
    final duration = Duration(days: type.cycleDays);
    final number = elapsed.isNegative
        ? 0
        : elapsed.inMicroseconds ~/ duration.inMicroseconds + 1;
    final end =
        schedule?.boundary(number, type) ?? start.add(duration * number);
    return KhatmaCycle(number, end, end.difference(now));
  }

  static DateTime deadline(Khatma khatma, int cycle) =>
      khatma.schedule?.boundary(cycle, khatma.type) ??
      khatma.startDate.add(Duration(days: khatma.type.cycleDays * cycle));

  final int number;
  final DateTime end;
  final Duration remaining;

  int juzFor(int slot, {bool next = false}) {
    final cycle = number == 0 ? 1 : number + (next ? 1 : 0);
    return juzForAssignment(cycle, slot);
  }

  static int juzForAssignment(int cycle, int slot) =>
      (slot + cycle - 1) % Khatma.maxMembers + 1;

  @override
  List<Object> get props => [number, end, remaining];
}

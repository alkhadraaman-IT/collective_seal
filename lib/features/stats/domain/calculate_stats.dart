import 'package:timezone/timezone.dart' as tz;

import 'stats_state.dart';

StatsState calculateStats({
  required Iterable<StatsAssignment> assignments,
  required Iterable<StatsReading> readings,
  required int active,
  required DateTime now,
  required tz.Location? location,
  required bool completeHistory,
  required bool offline,
  String? refreshError,
}) {
  final deadlineByAssignment = {
    for (final assignment in assignments) assignment.key: assignment.deadline,
  };
  final readingById = {for (final reading in readings) reading.key: reading};
  final completed = <StatsAssignmentKey>{};
  final onTime = <StatsAssignmentKey>{};
  var hasUnknownAssignment = false;
  DateTime local(DateTime date) =>
      location == null ? date.toLocal() : tz.TZDateTime.from(date, location);
  final localNow = local(now);
  final months = {
    for (var offset = 0; offset < 6; offset++)
      _month(DateTime.utc(localNow.year, localNow.month - offset)): 0,
  };

  for (final reading in readingById.values) {
    final assignment = reading.assignment;
    if (assignment.substituteFor == null) completed.add(assignment);
    final deadline = deadlineByAssignment[assignment];
    if (deadline == null) {
      hasUnknownAssignment = true;
    } else if (!reading.doneAt.isAfter(deadline)) {
      onTime.add(assignment);
    }
    final month = _month(local(reading.doneAt));
    final total = months[month];
    if (total != null) months[month] = total + 1;
  }

  return StatsState(
    months: [
      for (final entry in months.entries)
        (year: entry.key.year, month: entry.key.month, total: entry.value),
    ],
    completed: completed.length,
    read: readingById.length,
    active: active,
    onTime: onTime.length,
    assigned: deadlineByAssignment.length,
    pending: readings.any((reading) => reading.pending),
    completeHistory: completeHistory && !hasUnknownAssignment,
    offline: offline,
    refreshError: refreshError,
  );
}

({int year, int month}) _month(DateTime date) =>
    (year: date.year, month: date.month);

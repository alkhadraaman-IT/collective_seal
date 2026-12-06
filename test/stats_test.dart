import 'dart:async';

import 'package:collective_seal/core/errors/failure.dart';
import 'package:collective_seal/features/stats/domain/calculate_stats.dart';
import 'package:collective_seal/features/stats/domain/stats_state.dart';
import 'package:collective_seal/features/stats/domain/stats_use_cases.dart';
import 'package:collective_seal/features/stats/presentation/stats_notifier.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

StatsAssignmentKey key(String group, int cycle, [String? substituteFor]) =>
    (khatmaId: group, cycle: cycle, substituteFor: substituteFor);

StatsReading reading(
  StatsAssignmentKey assignment,
  String id,
  DateTime date, {
  bool pending = false,
}) => StatsReading(
  (khatmaId: assignment.khatmaId, id: id),
  assignment,
  date,
  pending: pending,
);

void main() {
  setUpAll(tzdata.initializeTimeZones);

  test(
    'deduplicates history, keeps pending status and counts substitutes on time',
    () {
      final february = DateTime.utc(2026, 2, 1);
      final own = key('left-group', 1);
      final missed = key('left-group', 2);
      final late = key('active-group', 1);
      final substitute = key('active-group', 1, 'other');
      final state = calculateStats(
        assignments: [
          StatsAssignment(own, february),
          StatsAssignment(missed, february),
          StatsAssignment(late, february),
          StatsAssignment(substitute, february),
        ],
        readings: [
          reading(own, '1_user', february, pending: true),
          reading(own, '1_user', february),
          reading(late, '1_user', february.add(const Duration(seconds: 1))),
          reading(substitute, '1_user_other', february),
        ],
        active: 1,
        now: february,
        location: tz.UTC,
        completeHistory: true,
        offline: true,
      );
      expect(state.completed, 2);
      expect(state.read, 3);
      expect(state.assigned, 4);
      expect(state.onTime, 2);
      expect(state.commitment, .5);
      expect(state.active, 1);
      expect(state.earned(StatsMedal.bronze), isTrue);
      expect(state.earned(StatsMedal.silver), isFalse);
      expect(state.pending && state.offline && state.completeHistory, isTrue);
    },
  );

  test('buckets readings by local month and exposes unknown assignments', () {
    final assignment = key('group', 1);
    final state = calculateStats(
      assignments: [],
      readings: [
        reading(assignment, '1_user', DateTime.utc(2026, 1, 31, 21, 1)),
        reading(assignment, 'old', DateTime.utc(2025, 6)),
      ],
      active: 0,
      now: DateTime.utc(2026, 1, 31, 22),
      location: tz.getLocation('Asia/Damascus'),
      completeHistory: true,
      offline: false,
    );
    expect(state.months.first, (year: 2026, month: 2, total: 1));
    expect(state.months.last, (year: 2025, month: 9, total: 0));
    expect(state.read, 2);
    expect(state.commitment, isNull);
    expect(state.completeHistory, isFalse);
  });

  test('medals unlock at the approved thresholds', () {
    for (final (medal, count) in {
      StatsMedal.bronze: 1,
      StatsMedal.silver: 5,
      StatsMedal.gold: 10,
      StatsMedal.platinum: 30,
    }.entries.map((entry) => (entry.key, entry.value))) {
      expect(
        StatsState(months: const [], completed: count - 1).earned(medal),
        isFalse,
      );
      expect(
        StatsState(months: const [], completed: count).earned(medal),
        isTrue,
      );
    }
  });

  test(
    'notifier emits cached offline data and normalizes use case failures',
    () async {
      final repository = _StatsRepository();
      final container = ProviderContainer.test(
        overrides: [
          watchStatsUseCaseProvider.overrideWithValue(
            WatchStatsUseCase(repository),
          ),
        ],
      );
      final emitted = <AsyncValue<StatsState>>[];
      final listener = container.listen(
        statsProvider,
        (_, next) => emitted.add(next),
      );
      addTearDown(listener.close);
      addTearDown(repository.states.close);

      final first = container.read(statsProvider.future);
      const cached = StatsState(
        months: [],
        read: 1,
        pending: true,
        offline: true,
      );
      repository.states.add(right(cached));
      expect(await first, cached);
      const failure = Failure('تعذّر تحميل الإحصاءات.');
      repository.states.add(left(failure));
      await container.pump();
      expect(emitted.last.error, failure);
    },
  );
}

class _StatsRepository implements StatsRepository {
  final states = StreamController<Either<Failure, StatsState>>();

  @override
  Stream<Either<Failure, StatsState>> watch() => states.stream;
}

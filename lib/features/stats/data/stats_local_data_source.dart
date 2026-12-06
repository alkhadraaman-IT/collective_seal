import 'package:drift/drift.dart';

import '../../home/data/home_reading_model.dart';
import '../../home/domain/home_state.dart';
import '../../khatma/data/khatma_database.dart';
import '../../khatma/data/khatma_model.dart';
import '../../khatma/domain/khatma.dart';
import '../domain/stats_state.dart';
import 'stats_history_cache.dart';

typedef StatsSnapshot = ({StatsHistory history, int active});

class StatsLocalDataSource {
  const StatsLocalDataSource(this._db);

  final KhatmaDatabase _db;

  Stream<StatsSnapshot> watch(String uid, DateTime Function() clock) => _db
      .customSelect(
        'SELECT 1',
        readsFrom: {
          _db.statsAssignments,
          _db.statsReadings,
          _db.statsCoverage,
          _db.homeReadings,
          _db.khatmaMembers,
          _db.khatmasTable,
        },
      )
      .watch()
      .asyncMap((_) => snapshot(uid, clock()));

  Future<StatsSnapshot> snapshot(
    String uid,
    DateTime now,
  ) => _db.transaction(() async {
    final historyAssignments = await (_db.select(
      _db.statsAssignments,
    )..where((row) => row.uid.equals(uid))).get();
    final historyReadings = await (_db.select(
      _db.statsReadings,
    )..where((row) => row.uid.equals(uid))).get();
    final coverage = await (_db.select(
      _db.statsCoverage,
    )..where((row) => row.uid.equals(uid))).getSingleOrNull();
    final groups = _db.khatmasTable;
    final members = _db.khatmaMembers;
    final activeGroups =
        await (_db.select(groups).join([
              innerJoin(members, members.khatmaId.equalsExp(groups.id)),
            ])..where(
              members.uid.equals(uid) &
                  groups.sync.equalsValue(KhatmaSync.rejected).not(),
            ))
            .map((row) => KhatmaModel.fromDrift(row.readTable(groups)))
            .get();

    final local =
        await (_db.select(_db.homeReadings).join([
              innerJoin(groups, groups.id.equalsExp(_db.homeReadings.khatmaId)),
            ])..where(
              _db.homeReadings.uid.equals(uid) &
                  _db.homeReadings.syncError.isNull(),
            ))
            .get();
    final assignments = <StatsAssignment>[
      for (final group in activeGroups)
        if (HomeCycle.at(group, now) case final cycle when cycle.number > 0)
          StatsAssignment((
            khatmaId: group.id,
            cycle: cycle.number,
            substituteFor: null,
          ), cycle.end),
      for (final row in local)
        _localAssignment(
          row.readTable(_db.homeReadings),
          row.readTable(groups),
        ),
      for (final row in historyAssignments)
        StatsAssignment((
          khatmaId: row.khatmaId,
          cycle: row.cycle,
          substituteFor: row.substituteFor.isEmpty ? null : row.substituteFor,
        ), row.deadline),
    ];
    final readings = <StatsReading>[
      for (final row in local) _localReading(row.readTable(_db.homeReadings)),
      for (final row in historyReadings)
        StatsReading(
          (khatmaId: row.khatmaId, id: row.readingId),
          (
            khatmaId: row.khatmaId,
            cycle: row.cycle,
            substituteFor: row.substituteFor,
          ),
          row.doneAt,
        ),
    ];
    return (
      history: (
        assignments: assignments,
        readings: readings,
        complete: coverage?.complete ?? false,
      ),
      active: activeGroups.length,
    );
  });

  StatsAssignment _localAssignment(
    HomeReading reading,
    KhatmasTableData group,
  ) => StatsAssignment(
    _key(reading),
    group.startDate.add(group.type.cycleDuration * reading.cycle),
  );

  StatsReading _localReading(HomeReading row) => StatsReading(
    (
      khatmaId: row.khatmaId,
      id: HomeReadingModel.documentId(row.cycle, row.uid),
    ),
    _key(row),
    row.doneAt,
    pending: row.pendingSync,
  );

  StatsAssignmentKey _key(HomeReading row) => (
    khatmaId: row.khatmaId,
    cycle: row.cycle,
    substituteFor: row.substituteFor,
  );
}

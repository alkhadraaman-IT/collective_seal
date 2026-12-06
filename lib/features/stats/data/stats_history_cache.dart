import 'package:drift/drift.dart';

import '../../khatma/data/khatma_database.dart';
import '../domain/stats_state.dart';

typedef StatsHistory = ({
  List<StatsAssignment> assignments,
  List<StatsReading> readings,
  bool complete,
});

class StatsHistoryCache {
  const StatsHistoryCache(this._db);

  final KhatmaDatabase _db;

  Future<void> cache(
    String uid,
    StatsHistory history,
    bool Function() isCurrent,
  ) => _db.transaction(() async {
    if (!isCurrent()) return;
    await _db.batch((batch) {
      batch.deleteWhere(_db.statsAssignments, (row) => row.uid.equals(uid));
      batch.deleteWhere(_db.statsReadings, (row) => row.uid.equals(uid));
      batch.insertAll(_db.statsAssignments, [
        for (final assignment in history.assignments)
          StatsAssignmentData(
            uid: uid,
            khatmaId: assignment.key.khatmaId,
            cycle: assignment.key.cycle,
            substituteFor: assignment.key.substituteFor ?? '',
            deadline: assignment.deadline,
          ),
      ]);
      batch.insertAll(_db.statsReadings, [
        for (final reading in history.readings)
          StatsReadingData(
            uid: uid,
            khatmaId: reading.key.khatmaId,
            readingId: reading.key.id,
            cycle: reading.assignment.cycle,
            substituteFor: reading.assignment.substituteFor,
            doneAt: reading.doneAt,
          ),
      ]);
      batch.insert(
        _db.statsCoverage,
        StatsCoverageData(uid: uid, complete: history.complete),
        mode: InsertMode.insertOrReplace,
      );
    });
  });
}

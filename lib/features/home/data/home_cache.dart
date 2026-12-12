import 'package:drift/drift.dart';

import '../../khatma/data/khatma_database.dart';
import '../../khatma/domain/khatma.dart';
import 'home_remote_data_source.dart';

class HomeCache {
  const HomeCache(this._db);

  final KhatmaDatabase _db;

  Future<Set<String>> knownMemberships(String uid) async {
    final group = _db.khatmasTable;
    final member = _db.khatmaMembers;
    final query =
        _db.select(member).join([
          innerJoin(
            group,
            group.id.equalsExp(member.khatmaId),
            useColumns: false,
          ),
        ])..where(
          member.uid.equals(uid) & group.sync.equalsValue(KhatmaSync.synced),
        );
    return (await query.get())
        .map((row) => row.readTable(member).khatmaId)
        .toSet();
  }

  Future<void> replace(
    String uid,
    Set<String> previouslySynced,
    HomeRemoteSnapshot snapshot, {
    bool Function()? isCurrent,
  }) => _db.transaction(() async {
    if (isCurrent != null && !isCurrent()) return;
    final removed = previouslySynced.difference({
      ...snapshot.unavailable,
      for (final group in snapshot.groups) group.khatma.id,
    })..addAll(snapshot.revoked);
    if (removed.isNotEmpty) {
      await (_db.delete(
        _db.khatmaMembers,
      )..where((row) => row.uid.equals(uid) & row.khatmaId.isIn(removed))).go();
    }
    for (final group in snapshot.groups) {
      await _db
          .into(_db.khatmasTable)
          .insertOnConflictUpdate(group.khatma.toDrift());
      await _db.into(_db.khatmaMembers).insertOnConflictUpdate(group.member);
      if (snapshot.vacancies[group.khatma.id] case final vacancies?) {
        await (_db.delete(_db.vacantAssignments)..where(
              (row) =>
                  row.khatmaId.equals(group.khatma.id) &
                  row.cycle.equals(group.cycle),
            ))
            .go();
        await _db.batch(
          (batch) => batch.insertAll(_db.vacantAssignments, vacancies),
        );
      }
      await (_db.delete(_db.homeReadings)..where(
            (row) =>
                row.khatmaId.equals(group.khatma.id) &
                row.cycle.equals(group.cycle) &
                row.pendingSync.not() &
                row.syncError.isNull(),
          ))
          .go();
      await mergeReadings(uid, group.readings);
    }
  });

  Future<void> mergeReadings(String uid, List<HomeReading> readings) =>
      _db.batch((batch) {
        for (final reading in readings) {
          batch.insert(
            _db.homeReadings,
            reading,
            onConflict: DoUpdate(
              (_) => reading.toCompanion(false),
              where: ($HomeReadingsTable existing) =>
                  existing.pendingSync.not() | existing.uid.equals(uid),
            ),
          );
        }
      });
}

import 'package:drift/drift.dart';

import '../../khatma/data/khatma_database.dart';
import '../../khatma/data/khatma_model.dart';
import '../domain/member_roster.dart';
import 'roster_member_model.dart';

class MemberRosterLocalDataSource {
  const MemberRosterLocalDataSource(this._db);
  final KhatmaDatabase _db;

  Stream<MemberRosterSnapshot?> watch(RosterKey key, String query) {
    final headers = _db.memberRosterHeaders;
    final entries = _db.memberRosterEntries;
    final khatmas = _db.khatmasTable;
    // Keep the header when a roster is empty or the search matches no rows.
    final statement =
        _db.select(headers).join([
            leftOuterJoin(khatmas, khatmas.id.equalsExp(headers.khatmaId)),
            leftOuterJoin(
              entries,
              entries.adminId.equalsExp(headers.adminId) &
                  entries.khatmaId.equalsExp(headers.khatmaId) &
                  FunctionCallExpression<int>('instr', [
                    entries.displayName.lower(),
                    Variable.withString(query.trim().toLowerCase()),
                  ]).isBiggerThanValue(0),
            ),
          ])
          ..where(
            headers.adminId.equals(key.adminId) &
                headers.khatmaId.equals(key.khatmaId),
          )
          ..orderBy([
            OrderingTerm.asc(entries.standby),
            OrderingTerm.asc(entries.slot),
            OrderingTerm.asc(entries.joinedAt, nulls: NullsOrder.last),
            OrderingTerm.asc(entries.displayName),
            OrderingTerm.asc(entries.uid),
          ]);
    return statement.watch().map((rows) {
      if (rows.isEmpty) return null;
      final header = rows.first.readTable(headers);
      final khatma = rows.first.readTableOrNull(khatmas);
      return MemberRosterSnapshot(
        type: header.type,
        startDate: header.startDate,
        schedule: khatma == null
            ? null
            : KhatmaModel.fromDrift(khatma).schedule,
        cyclesPassed: header.cyclesPassed,
        activeCount: header.activeCount,
        waitlistCount: header.waitlistCount,
        members: List.unmodifiable([
          for (final row in rows)
            if (row.readTableOrNull(entries) case final entry?)
              RosterMemberModel.fromDrift(entry),
        ]),
      );
    });
  }

  Future<void> replace(
    RosterKey key,
    MemberRosterSnapshot snapshot,
    bool Function() isCurrent,
  ) => _db.transaction(() async {
    if (!isCurrent()) return;
    await _deleteEntries(key);
    await _db
        .into(_db.memberRosterHeaders)
        .insertOnConflictUpdate(
          MemberRosterHeader(
            khatmaId: key.khatmaId,
            adminId: key.adminId,
            type: snapshot.type,
            startDate: snapshot.startDate,
            cyclesPassed: snapshot.cyclesPassed,
            activeCount: snapshot.activeCount,
            waitlistCount: snapshot.waitlistCount,
          ),
        );
    await _db.batch(
      (batch) => batch.insertAll(
        _db.memberRosterEntries,
        snapshot.members.map(
          (member) => RosterMemberModel.toDrift(key, member),
        ),
      ),
    );
  });

  Future<void> clear(RosterKey key, {bool Function()? isCurrent}) =>
      _db.transaction(() async {
        if (isCurrent != null && !isCurrent()) return;
        await _deleteEntries(key);
        await (_db.delete(_db.memberRosterHeaders)..where(
              (row) =>
                  row.adminId.equals(key.adminId) &
                  row.khatmaId.equals(key.khatmaId),
            ))
            .go();
      });

  Future<int> _deleteEntries(RosterKey key) =>
      (_db.delete(_db.memberRosterEntries)..where(
            (row) =>
                row.adminId.equals(key.adminId) &
                row.khatmaId.equals(key.khatmaId),
          ))
          .go();
}

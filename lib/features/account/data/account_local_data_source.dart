import 'package:drift/drift.dart';

import '../../khatma/data/khatma_database.dart';
import '../../khatma/domain/khatma.dart';

@DataClassName('AccountProfileData')
class AccountProfiles extends Table {
  TextColumn get uid => text()();
  TextColumn get name => text()();

  @override
  Set<Column> get primaryKey => {uid};
}

class AccountLocalDataSource {
  const AccountLocalDataSource(this.db);

  final KhatmaDatabase db;

  static const _cleanupKey = 'account.signOutCleanupUid';

  Future<String?> pendingCleanup() async => (await (db.select(
    db.appSettings,
  )..where((row) => row.key.equals(_cleanupKey))).getSingleOrNull())?.value;

  Future<void> recordCleanup(String uid) => db
      .into(db.appSettings)
      .insertOnConflictUpdate(AppSetting(key: _cleanupKey, value: uid));

  Future<void> forgetCleanup(String uid) async {
    await (db.delete(db.appSettings)
          ..where((row) => row.key.equals(_cleanupKey) & row.value.equals(uid)))
        .go();
  }

  Stream<String?> watchName(String uid) =>
      (db.select(db.accountProfiles)..where((row) => row.uid.equals(uid)))
          .watchSingleOrNull()
          .map((row) => row?.name);

  Future<void> cacheName(String uid, String? name, bool Function() isCurrent) =>
      db.transaction(() async {
        if (!isCurrent()) return;
        if (name == null) {
          await (db.delete(
            db.accountProfiles,
          )..where((row) => row.uid.equals(uid))).go();
        } else {
          await db
              .into(db.accountProfiles)
              .insertOnConflictUpdate(AccountProfileData(uid: uid, name: name));
        }
      });

  Future<bool> hasPending(String uid) async {
    final readings = db.select(db.homeReadings)
      ..where((row) => row.uid.equals(uid) & row.pendingSync)
      ..limit(1);
    final khatmas = db.select(db.khatmasTable)
      ..where(
        (row) =>
            row.adminId.equals(uid) & row.sync.equalsValue(KhatmaSync.pending),
      )
      ..limit(1);
    final help = db.select(db.wirdJournals)
      ..where((row) => row.uid.equals(uid) & row.pendingSync)
      ..limit(1);
    return await readings.getSingleOrNull() != null ||
        await khatmas.getSingleOrNull() != null ||
        await help.getSingleOrNull() != null;
  }

  Future<void> clear(String uid) async {
    await (db.delete(
      db.memberRosterEntries,
    )..where((row) => row.adminId.equals(uid))).go();
    await (db.delete(
      db.memberRosterHeaders,
    )..where((row) => row.adminId.equals(uid))).go();
    final members = db.khatmaMembers;
    final memberships = await (db.select(
      members,
    )..where((row) => row.uid.equals(uid))).get();
    final memberGroupIds = memberships.map((row) => row.khatmaId);

    await (db.delete(
      db.statsAssignments,
    )..where((row) => row.uid.equals(uid))).go();
    await (db.delete(
      db.statsReadings,
    )..where((row) => row.uid.equals(uid))).go();
    await (db.delete(
      db.statsCoverage,
    )..where((row) => row.uid.equals(uid))).go();
    await (db.delete(
      db.accountProfiles,
    )..where((row) => row.uid.equals(uid))).go();
    await (db.delete(
      db.khatmaProfiles,
    )..where((row) => row.uid.equals(uid))).go();
    await (db.delete(
      db.wirdJournals,
    )..where((row) => row.uid.equals(uid))).go();
    await (db.delete(
      db.homeReadings,
    )..where((row) => row.uid.equals(uid))).go();
    await (db.delete(
      db.khatmaMembers,
    )..where((row) => row.uid.equals(uid))).go();
    await (db.delete(db.vacantAssignments)..where(
          (row) =>
              row.khatmaId.isIn(memberGroupIds) &
              notExistsQuery(
                db.select(members)
                  ..where((member) => member.khatmaId.equalsExp(row.khatmaId)),
              ),
        ))
        .go();
    await (db.delete(db.khatmaSlots)..where((row) => row.uid.equals(uid))).go();
    final group = db.khatmasTable;
    final slots = db.khatmaSlots;
    final readings = db.homeReadings;
    final journals = db.wirdJournals;
    // A group cache can still be in use by another account on this device.
    await (db.delete(group)..where(
          (row) =>
              (row.adminId.equals(uid) | row.id.isIn(memberGroupIds)) &
              notExistsQuery(
                db.select(members)
                  ..where((member) => member.khatmaId.equalsExp(row.id)),
              ) &
              notExistsQuery(
                db.select(slots)
                  ..where((slot) => slot.khatmaId.equalsExp(row.id)),
              ) &
              notExistsQuery(
                db.select(readings)
                  ..where((reading) => reading.khatmaId.equalsExp(row.id)),
              ) &
              notExistsQuery(
                db.select(journals)
                  ..where((journal) => journal.khatmaId.equalsExp(row.id)),
              ),
        ))
        .go();
  }
}

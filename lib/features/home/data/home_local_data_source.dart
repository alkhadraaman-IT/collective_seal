import 'package:drift/drift.dart';

import '../../../core/errors/failure.dart';
import '../../khatma/data/khatma_database.dart';
import '../../khatma/data/khatma_model.dart';
import '../../khatma/domain/khatma.dart';
import '../domain/home_state.dart';
import 'home_reading_model.dart';

class HomeLocalDataSource {
  const HomeLocalDataSource(this.db);

  final KhatmaDatabase db;

  Future<void> saveReading(
    String uid,
    String id,
    int expectedCycle,
    DateTime now, {
    bool Function()? isCurrent,
  }) => db.transaction(() async {
    if (isCurrent != null && !isCurrent()) {
      throw const Failure('تغيّر الحساب. حاول مجددًا.');
    }
    final member =
        await (db.select(db.khatmaMembers)
              ..where((row) => row.uid.equals(uid) & row.khatmaId.equals(id)))
            .getSingleOrNull();
    final group = await (db.select(
      db.khatmasTable,
    )..where((row) => row.id.equals(id))).getSingleOrNull();
    if (member == null ||
        group == null ||
        group.sync == KhatmaSync.rejected ||
        member.slot < 0 ||
        member.slot >= Khatma.maxMembers) {
      throw const Failure('تعذّر تسجيل القراءة لهذا المقعد.');
    }
    final khatma = KhatmaModel.fromDrift(group);
    final cycle = HomeCycle.at(khatma, now);
    if (cycle.number == 0 || cycle.number != expectedCycle) {
      throw const Failure('تغيّرت الدورة. حاول مجددًا.');
    }
    await db
        .into(db.homeReadings)
        .insert(
          HomeReading(
            khatmaId: id,
            assignmentId: khatma.schedule == null
                ? HomeReadingModel.legacyId(cycle.number, uid)
                : HomeReadingModel.assignmentId(cycle.number, member.slot),
            cycle: cycle.number,
            uid: uid,
            slot: member.slot,
            juz: cycle.juzFor(member.slot),
            doneAt: now,
            pendingSync: true,
          ),
          mode: InsertMode.insertOrIgnore,
        );
  });

  Future<List<HomeReading>> pending(String uid) async {
    final reading = db.homeReadings;
    final khatma = db.khatmasTable;
    final member = db.khatmaMembers;
    final rows =
        await (db.select(reading).join([
              innerJoin(
                khatma,
                khatma.id.equalsExp(reading.khatmaId),
                useColumns: false,
              ),
              innerJoin(
                member,
                member.khatmaId.equalsExp(reading.khatmaId) &
                    member.uid.equalsExp(reading.uid),
                useColumns: false,
              ),
            ])..where(
              reading.uid.equals(uid) &
                  reading.pendingSync &
                  khatma.sync.equalsValue(KhatmaSync.synced),
            ))
            .get();
    return rows.map((row) => row.readTable(reading)).toList();
  }

  Future<void> finish(
    HomeReading reading, {
    required bool Function() isCurrent,
    String? error,
  }) => db.transaction(() async {
    if (!isCurrent()) return;
    await (db.update(db.homeReadings)..where(
          (row) =>
              row.khatmaId.equals(reading.khatmaId) &
              row.assignmentId.equals(reading.assignmentId) &
              row.uid.equals(reading.uid) &
              row.pendingSync,
        ))
        .write(
          HomeReadingsCompanion(
            pendingSync: const Value(false),
            syncError: Value(error),
          ),
        );
  });
}

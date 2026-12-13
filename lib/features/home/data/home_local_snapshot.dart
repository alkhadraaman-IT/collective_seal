import 'package:drift/drift.dart';

import '../../dua/domain/dua_prompt.dart';
import '../../khatma/data/khatma_database.dart';
import '../../khatma/data/khatma_model.dart';
import '../../khatma/domain/khatma.dart';
import '../domain/home_state.dart';
import 'home_reading_model.dart';

class HomeLocalSnapshot {
  const HomeLocalSnapshot(this.db);

  final KhatmaDatabase db;

  Stream<void> changes() => db
      .customSelect(
        'SELECT 1',
        readsFrom: {
          db.khatmasTable,
          db.khatmaMembers,
          db.khatmaProfiles,
          db.homeReadings,
          db.vacantAssignments,
        },
      )
      .watch()
      .map((_) {});

  Future<HomeState> snapshot(
    String uid,
    DateTime now,
  ) => db.transaction(() async {
    final profile = await (db.select(
      db.khatmaProfiles,
    )..where((row) => row.uid.equals(uid))).getSingleOrNull();
    final members = await (db.select(
      db.khatmaMembers,
    )..where((row) => row.uid.equals(uid))).get();
    if (members.isEmpty) return HomeState(name: profile?.name);

    final ids = members.map((member) => member.khatmaId);
    final rows = await (db.select(
      db.khatmasTable,
    )..where((row) => row.id.isIn(ids))).get();
    final byId = {for (final row in rows) row.id: KhatmaModel.fromDrift(row)};
    final cycles = {
      for (final khatma in byId.values) khatma.id: HomeCycle.at(khatma, now),
    };
    final readings =
        await (db.select(db.homeReadings)..where(
              (row) =>
                  row.khatmaId.isIn(ids) &
                  (row.cycle.isIn(cycles.values.map((cycle) => cycle.number)) |
                      (row.uid.equals(uid) &
                          (row.pendingSync | row.syncError.isNotNull()))),
            ))
            .get();
    final readingsByGroup = <String, List<HomeReading>>{};
    for (final reading in readings) {
      (readingsByGroup[reading.khatmaId] ??= []).add(reading);
    }
    final vacancies =
        await (db.select(db.vacantAssignments)..where(
              (row) =>
                  row.khatmaId.isIn(ids) &
                  row.cycle.isIn(cycles.values.map((cycle) => cycle.number)),
            ))
            .get();
    final vacanciesByGroup = <String, List<VacantAssignment>>{};
    for (final vacancy in vacancies) {
      if (cycles[vacancy.khatmaId]?.number == vacancy.cycle) {
        (vacanciesByGroup[vacancy.khatmaId] ??= []).add(vacancy);
      }
    }

    final cards =
        [
          for (final member in members)
            if (byId[member.khatmaId] case final khatma?)
              _card(
                khatma,
                member,
                cycles[khatma.id]!,
                readingsByGroup[khatma.id] ?? [],
                vacanciesByGroup[khatma.id] ?? [],
              ),
        ]..sort((a, b) {
          int rank(HomeKhatma card) => card.canRead
              ? 0
              : card.isDone
              ? 1
              : 2;
          final byRank = rank(a).compareTo(rank(b));
          if (byRank != 0) return byRank;
          final byEnd = a.cycle.end.compareTo(b.cycle.end);
          return byEnd == 0 ? a.khatma.id.compareTo(b.khatma.id) : byEnd;
        });
    final fallback = members.first.displayName;
    return HomeState(
      name: profile?.name ?? (fallback.isEmpty ? null : fallback),
      khatmas: List.unmodifiable(cards),
    );
  });

  HomeKhatma _card(
    KhatmaModel khatma,
    KhatmaMember member,
    HomeCycle cycle,
    List<HomeReading> readings,
    List<VacantAssignment> vacancies,
  ) {
    final own = readings.where((reading) => reading.uid == member.uid);
    final synced = readings.where(
      (row) =>
          row.cycle == cycle.number &&
          !row.pendingSync &&
          row.syncError == null &&
          row.juz >= 1 &&
          row.juz <= Khatma.maxMembers,
    );
    final duaTriggers = {
      if (cycle.number > 0 && khatma.sync == KhatmaSync.synced) ...{
        if (synced.any(
          (row) =>
              row.juz == Khatma.maxMembers &&
              (row.readerUid ?? (row.substituteFor == null ? row.uid : null)) ==
                  member.uid,
        ))
          DuaTrigger.personal,
        if (synced.map((row) => row.juz).toSet().length == Khatma.maxMembers)
          DuaTrigger.group,
      },
    };
    final completed = {
      for (final reading in readings)
        if (reading.cycle == cycle.number && reading.syncError == null)
          reading.slot,
    };
    final legacyId = HomeReadingModel.legacyId(cycle.number, member.uid);
    final seatId = HomeReadingModel.assignmentId(cycle.number, member.slot);
    return HomeKhatma(
      khatma: khatma,
      cycle: cycle,
      slot: member.slot,
      memberUid: member.uid,
      completedSlots: completed.length,
      duaTriggers: Set.unmodifiable(duaTriggers),
      isDone: readings.any(
        (reading) =>
            reading.cycle == cycle.number &&
            ((khatma.schedule == null &&
                    reading.assignmentId == legacyId &&
                    reading.uid == member.uid) ||
                (reading.assignmentId == seatId &&
                    (reading.uid == member.uid || reading.syncError == null))),
      ),
      vacanciesKnown: vacancies.length == Khatma.maxMembers - 1,
      volunteerAssignments: [
        for (final vacancy in vacancies)
          if (vacancy.isVacant || vacancy.readerUid != null)
            VolunteerAssignment(
              slot: vacancy.slot,
              juz: cycle.juzFor(vacancy.slot),
              readerUid: vacancy.readerUid,
              isVacant: vacancy.isVacant,
              isDone: completed.contains(vacancy.slot),
            ),
      ]..sort((a, b) => a.juz.compareTo(b.juz)),
      pendingSync: own.any((reading) => reading.pendingSync),
      syncError:
          own
              .where((reading) => reading.syncError != null)
              .map((reading) => reading.syncError)
              .firstOrNull ??
          khatma.syncError,
    );
  }
}

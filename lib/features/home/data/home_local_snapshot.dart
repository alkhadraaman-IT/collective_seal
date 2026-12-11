import 'package:drift/drift.dart';

import '../../khatma/data/khatma_database.dart';
import '../../khatma/data/khatma_model.dart';
import '../domain/home_state.dart';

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

    final cards =
        [
          for (final member in members)
            if (byId[member.khatmaId] case final khatma?)
              _card(
                khatma,
                member,
                cycles[khatma.id]!,
                readingsByGroup[khatma.id] ?? [],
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
  ) {
    final own = readings.where((reading) => reading.uid == member.uid);
    return HomeKhatma(
      khatma: khatma,
      cycle: cycle,
      slot: member.slot,
      memberUid: member.uid,
      completedSlots: {
        for (final reading in readings)
          if (reading.cycle == cycle.number && reading.syncError == null)
            reading.slot,
      }.length,
      isDone:
          (khatma.schedule == null
                  ? own
                  : readings.where(
                      (reading) =>
                          reading.slot == member.slot &&
                          (reading.uid == member.uid ||
                              reading.syncError == null),
                    ))
              .any((reading) => reading.cycle == cycle.number),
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

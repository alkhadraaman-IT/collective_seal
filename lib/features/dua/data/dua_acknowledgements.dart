import 'package:drift/drift.dart';

import '../../khatma/data/khatma_database.dart';
import '../domain/dua_prompt.dart';

class DuaAcknowledgements extends Table {
  TextColumn get uid => text()();
  TextColumn get khatmaId => text()();
  IntColumn get cycle => integer()();
  TextColumn get triggerType => textEnum<DuaTrigger>()();

  @override
  Set<Column> get primaryKey => {uid, khatmaId, cycle, triggerType};
}

class DuaAcknowledgementStore {
  const DuaAcknowledgementStore(this._db);

  final KhatmaDatabase _db;

  Future<Set<DuaTrigger>> acknowledged(DuaCycle key) async {
    final rows =
        await (_db.select(_db.duaAcknowledgements)..where(
              (row) =>
                  row.uid.equals(key.uid) &
                  row.khatmaId.equals(key.khatmaId) &
                  row.cycle.equals(key.cycle),
            ))
            .get();
    return rows.map((row) => row.triggerType).toSet();
  }

  Future<void> acknowledge(DuaPrompt prompt) => _db.batch((batch) {
    batch.insertAll(_db.duaAcknowledgements, [
      for (final trigger in prompt.triggers)
        DuaAcknowledgement(
          uid: prompt.key.uid,
          khatmaId: prompt.key.khatmaId,
          cycle: prompt.key.cycle,
          triggerType: trigger,
        ),
    ], mode: InsertMode.insertOrIgnore);
  });
}

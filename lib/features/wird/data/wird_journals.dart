import 'package:drift/drift.dart';

class WirdJournals extends Table {
  TextColumn get khatmaId => text()();
  IntColumn get cycle => integer()();
  TextColumn get uid => text()();
  TextColumn get note => text().withDefault(const Constant(''))();
  IntColumn get helpJuz => integer().nullable()();
  BoolColumn get pendingSync => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {khatmaId, cycle, uid};
}

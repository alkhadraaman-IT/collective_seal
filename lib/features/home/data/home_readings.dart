import 'package:drift/drift.dart';

import '../../khatma/data/khatma_database.dart';

class HomeReadings extends Table {
  TextColumn get khatmaId => text().references(KhatmasTable, #id)();
  TextColumn get assignmentId => text()();
  IntColumn get cycle => integer()();
  TextColumn get uid => text().nullable()();
  IntColumn get slot => integer()();
  IntColumn get juz => integer()();
  DateTimeColumn get doneAt => dateTime()();
  TextColumn get note => text().nullable()();
  TextColumn get substituteFor => text().nullable()();
  TextColumn get readerUid => text().nullable()();
  BoolColumn get pendingSync => boolean()();
  TextColumn get syncError => text().nullable()();

  @override
  Set<Column> get primaryKey => {khatmaId, assignmentId};
}

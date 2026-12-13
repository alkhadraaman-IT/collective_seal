import 'package:drift/drift.dart';

import '../../khatma/data/khatma_database.dart';

class VacantAssignments extends Table {
  TextColumn get khatmaId => text().references(KhatmasTable, #id)();
  IntColumn get cycle => integer()();
  IntColumn get slot => integer()();
  TextColumn get readerUid => text().nullable()();
  BoolColumn get isVacant => boolean()();

  @override
  Set<Column> get primaryKey => {khatmaId, cycle, slot};
}

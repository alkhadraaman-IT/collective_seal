import 'package:drift/drift.dart';

@DataClassName('StatsAssignmentData')
class StatsAssignments extends Table {
  TextColumn get uid => text()();
  TextColumn get khatmaId => text()();
  IntColumn get cycle => integer()();
  TextColumn get substituteFor => text()();
  IntColumn get deadline => integer().map(const StatsDateTimeConverter())();

  @override
  Set<Column> get primaryKey => {uid, khatmaId, cycle, substituteFor};
}

@DataClassName('StatsReadingData')
class StatsReadings extends Table {
  TextColumn get uid => text()();
  TextColumn get khatmaId => text()();
  TextColumn get readingId => text()();
  IntColumn get cycle => integer()();
  TextColumn get substituteFor => text().nullable()();
  IntColumn get doneAt => integer().map(const StatsDateTimeConverter())();

  @override
  Set<Column> get primaryKey => {uid, khatmaId, readingId};
}

@DataClassName('StatsCoverageData')
class StatsCoverage extends Table {
  TextColumn get uid => text()();
  BoolColumn get complete => boolean()();

  @override
  Set<Column> get primaryKey => {uid};
}

class StatsDateTimeConverter extends TypeConverter<DateTime, int> {
  const StatsDateTimeConverter();

  @override
  DateTime fromSql(int fromDb) =>
      DateTime.fromMicrosecondsSinceEpoch(fromDb, isUtc: true);

  @override
  int toSql(DateTime value) => value.microsecondsSinceEpoch;
}

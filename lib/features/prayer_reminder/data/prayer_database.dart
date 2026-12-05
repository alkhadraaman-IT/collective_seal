import 'package:drift/drift.dart';

import '../domain/prayer_settings.dart';

part 'prayer_database.g.dart';

class PrayerPreferences extends Table {
  IntColumn get id => integer()();
  BoolColumn get isEnabled => boolean()();
  IntColumn get minutesBefore => integer()();
  RealColumn get locationLat => real()();
  RealColumn get locationLng => real()();
  TextColumn get cityName => text()();
  TextColumn get timezoneId => text()();
  TextColumn get calculationMethod => textEnum<PrayerCalculationMethod>()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [PrayerPreferences])
class PrayerDatabase extends _$PrayerDatabase {
  PrayerDatabase(super.executor);

  @override
  int get schemaVersion => 1;
}

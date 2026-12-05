import '../../../core/utils/app_logger.dart';
import '../domain/prayer_settings.dart';
import 'prayer_database.dart';
import 'prayer_settings_model.dart';

class PrayerLocalDataSource {
  const PrayerLocalDataSource(this._database);
  final PrayerDatabase _database;

  Stream<PrayerSettings> watch() => _database
      .select(_database.prayerPreferences)
      .watchSingleOrNull()
      .map(_map);

  Future<PrayerSettings> read() async => _map(
    await _database.select(_database.prayerPreferences).getSingleOrNull(),
  );

  Future<void> save(PrayerSettings settings) async {
    await _database
        .into(_database.prayerPreferences)
        .insertOnConflictUpdate(PrayerSettingsModel.toDrift(settings));
    AppLogger.log('PrayerLocalDataSource.save: preferences saved');
  }

  PrayerSettings _map(PrayerPreference? row) =>
      row == null ? const PrayerSettings() : PrayerSettingsModel.fromDrift(row);
}

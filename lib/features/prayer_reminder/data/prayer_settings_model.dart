import 'package:drift/drift.dart';

import '../domain/prayer_settings.dart';
import 'prayer_database.dart';

class PrayerSettingsModel extends PrayerSettings {
  const PrayerSettingsModel({
    required super.isEnabled,
    required super.minutesBefore,
    required super.place,
    required super.calculationMethod,
  });

  factory PrayerSettingsModel.fromDrift(PrayerPreference row) =>
      PrayerSettingsModel(
        isEnabled: row.isEnabled,
        minutesBefore: row.minutesBefore,
        place: PrayerPlace(
          row.cityName,
          row.locationLat,
          row.locationLng,
          row.timezoneId,
          row.calculationMethod,
        ),
        calculationMethod: row.calculationMethod,
      );

  static PrayerPreferencesCompanion toDrift(PrayerSettings settings) {
    final place = settings.place!;
    return PrayerPreferencesCompanion.insert(
      id: const Value(1),
      isEnabled: settings.isEnabled,
      minutesBefore: settings.minutesBefore,
      locationLat: place.latitude,
      locationLng: place.longitude,
      cityName: place.cityName,
      timezoneId: place.timezoneId,
      calculationMethod: settings.calculationMethod,
    );
  }
}

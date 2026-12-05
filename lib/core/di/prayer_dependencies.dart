import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get_it/get_it.dart';
import 'package:timezone/data/latest_all.dart' as tz;

import '../../features/prayer_reminder/data/prayer_database.dart';
import '../../features/prayer_reminder/data/prayer_local_data_source.dart';
import '../../features/prayer_reminder/data/prayer_location_data_source.dart';
import '../../features/prayer_reminder/data/prayer_notification_scheduler.dart';
import '../../features/prayer_reminder/data/prayer_repository_impl.dart';
import '../../features/prayer_reminder/data/prayer_time_calculator.dart';
import '../../features/prayer_reminder/domain/prayer_repository.dart';
import '../../features/prayer_reminder/domain/prayer_use_cases.dart';

void configurePrayerDependencies(GetIt services) {
  tz.initializeTimeZones();
  services.registerLazySingleton(
    () => PrayerDatabase(
      driftDatabase(
        name: 'prayer_reminders',
        web: DriftWebOptions(
          sqlite3Wasm: Uri.parse('sqlite3.wasm'),
          driftWorker: Uri.parse('drift_worker.dart.js'),
        ),
      ),
    ),
    dispose: (database) => database.close(),
  );
  services.registerLazySingleton(() => PrayerLocalDataSource(services()));
  services.registerLazySingleton(() => const PrayerLocationDataSource());
  services.registerLazySingleton(() => const PrayerTimeCalculator());
  services.registerLazySingleton(
    () => PrayerNotificationScheduler(
      services(),
      FlutterLocalNotificationsPlugin(),
    ),
  );
  services.registerLazySingleton<PrayerRepository>(
    () => PrayerRepositoryImpl(services(), services(), services(), services()),
  );
  services.registerLazySingleton(() => GetPrayerTimesUseCase(services()));
  services.registerLazySingleton(() => UpdatePrayerSettingsUseCase(services()));
  services.registerLazySingleton(() => WatchPrayerSettingsUseCase(services()));
  services.registerLazySingleton(() => GetPrayerLocationUseCase(services()));
  services.registerLazySingleton(
    () => RefreshPrayerRemindersUseCase(services()),
  );
}

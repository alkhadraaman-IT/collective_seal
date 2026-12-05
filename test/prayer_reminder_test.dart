import 'package:collective_seal/features/prayer_reminder/data/prayer_database.dart';
import 'package:collective_seal/features/prayer_reminder/data/prayer_local_data_source.dart';
import 'package:collective_seal/features/prayer_reminder/data/prayer_location_data_source.dart';
import 'package:collective_seal/features/prayer_reminder/data/prayer_notification_scheduler.dart';
import 'package:collective_seal/features/prayer_reminder/data/prayer_repository_impl.dart';
import 'package:collective_seal/features/prayer_reminder/data/prayer_time_calculator.dart';
import 'package:collective_seal/features/prayer_reminder/domain/prayer_cities.dart';
import 'package:collective_seal/features/prayer_reminder/domain/prayer_settings.dart';
import 'package:collective_seal/features/prayer_reminder/domain/prayer_use_cases.dart';
import 'package:collective_seal/features/prayer_reminder/presentation/prayer_providers.dart';
import 'package:drift/native.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/data/latest_all.dart' as tz;

void main() {
  const calculator = PrayerTimeCalculator();
  final amman = prayerCities['الأردن']!.first;
  final toronto = prayerCities['كندا']!.first;
  late PrayerDatabase database;
  late PrayerLocalDataSource local;
  late PrayerRepositoryImpl repository;
  late UpdatePrayerSettingsUseCase update;
  late _CapturedScheduler scheduler;

  setUpAll(tz.initializeTimeZones);
  setUp(() {
    database = PrayerDatabase(NativeDatabase.memory());
    local = PrayerLocalDataSource(database);
    scheduler = _CapturedScheduler(calculator);
    repository = PrayerRepositoryImpl(
      local,
      const PrayerLocationDataSource(),
      calculator,
      scheduler,
    );
    update = UpdatePrayerSettingsUseCase(repository);
  });
  tearDown(() => database.close());

  test('calculates five Amman prayer times and finds next day Fajr', () {
    final now = DateTime.utc(2026, 12, 4, 20);
    final result = GetPrayerTimesUseCase(repository)(
      const PrayerSettings().withPlace(amman),
      now,
    );
    final schedule = result.fold((failure) => throw failure, (value) => value);
    expect(schedule.today.map((prayer) => prayer.name), PrayerName.values);
    expect(schedule.today.first.at.timeZoneOffset, const Duration(hours: 3));
    expect(schedule.nextAfter(now), schedule.tomorrow.first);
    expect(schedule.nextDayStarts.toUtc(), DateTime.utc(2026, 12, 4, 21));
  });

  test('calculates the selected city day across a spring DST boundary', () {
    final schedule = calculator.schedule(
      const PrayerSettings().withPlace(toronto),
      DateTime.utc(2026, 3, 8, 3),
    );
    expect(schedule.today.first.at.day, 7);
    expect(schedule.today.first.at.timeZoneOffset, const Duration(hours: -5));
    expect(schedule.tomorrow.first.at.day, 8);
    expect(
      schedule.tomorrow.first.at.timeZoneOffset,
      const Duration(hours: -4),
    );
  });

  test('rejects invalid updates without saving or scheduling', () async {
    final result = await update(const PrayerSettings(minutesBefore: -1));
    expect(result.isLeft(), isTrue);
    expect(await local.read(), const PrayerSettings());
    expect(scheduler.calls, isEmpty);
  });

  test(
    'notifier persists location, timezone and 10-minute reminder in Drift',
    () async {
      final container = ProviderContainer.test(
        overrides: [
          watchPrayerSettingsUseCaseProvider.overrideWithValue(
            WatchPrayerSettingsUseCase(repository),
          ),
          updatePrayerSettingsUseCaseProvider.overrideWithValue(update),
        ],
      );
      final subscription = container.listen(prayerSettingsProvider, (_, _) {});
      await container.read(prayerSettingsProvider.future);
      final actions = container.read(prayerActionsProvider.notifier);
      await actions.chooseCity(const PrayerSettings(), amman);
      final selected = await local.read();
      expect(selected.place, amman);

      await actions.setReminder(selected, true);
      final saved = await local.read();
      expect(saved.locationLat, amman.latitude);
      expect(saved.locationLng, amman.longitude);
      expect(saved.cityName, amman.cityName);
      expect(saved.isEnabled, isTrue);
      expect(saved.minutesBefore, 10);
      expect(saved.calculationMethod, PrayerCalculationMethod.jordan);
      expect(scheduler.calls.last, (selected.withReminder(true), true));

      await RefreshPrayerRemindersUseCase(repository)();
      expect(scheduler.calls.last, (saved, false));
      await actions.setReminder(saved, false);
      expect((await local.read()).isEnabled, isFalse);
      expect(scheduler.calls.last.$1.isEnabled, isFalse);
      subscription.close();
    },
  );
}

class _CapturedScheduler extends PrayerNotificationScheduler {
  _CapturedScheduler(PrayerTimeCalculator calculator)
    : super(calculator, FlutterLocalNotificationsPlugin());

  final calls = <(PrayerSettings, bool)>[];

  @override
  Future<void> reconcile(
    PrayerSettings settings, {
    bool requestPermission = false,
  }) async {
    calls.add((settings, requestPermission));
  }
}

import 'package:collective_seal/features/prayer_reminder/data/prayer_notification_scheduler.dart';
import 'package:collective_seal/features/prayer_reminder/data/prayer_time_calculator.dart';
import 'package:collective_seal/features/prayer_reminder/domain/prayer_cities.dart';
import 'package:collective_seal/features/prayer_reminder/domain/prayer_settings.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/data/latest_all.dart' as tz;

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('dexterous.com/flutter/local_notifications');
  const calculator = PrayerTimeCalculator();

  test(
    'queues exact offline alerts and removes only prayer alerts when disabled',
    () async {
      tz.initializeTimeZones();
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      AndroidFlutterLocalNotificationsPlugin.registerWith();
      final pending = <int, Map<Object?, Object?>>{
        42: {'id': 42, 'payload': 'unrelated-alert'},
      };
      var schedulingCalls = 0;
      final messenger = binding.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(channel, (call) async {
        switch (call.method) {
          case 'initialize':
          case 'areNotificationsEnabled':
          case 'canScheduleExactNotifications':
            return true;
          case 'pendingNotificationRequests':
            return pending.values.toList();
          case 'zonedSchedule':
            final args = call.arguments as Map<Object?, Object?>;
            pending[args['id']! as int] = args;
            schedulingCalls++;
            return null;
          case 'cancel':
            final args = call.arguments as Map<Object?, Object?>;
            pending.remove(args['id']);
            return null;
        }
        throw UnsupportedError(call.method);
      });
      addTearDown(() {
        messenger.setMockMethodCallHandler(channel, null);
        debugDefaultTargetPlatformOverride = null;
      });

      final settings = const PrayerSettings(isEnabled: true)
          .withPlace(prayerCities['الأردن']!.first);
      final scheduler = PrayerNotificationScheduler(
        calculator,
        FlutterLocalNotificationsPlugin(),
      );
      final now = DateTime.now();
      final schedule = calculator.schedule(settings, now);
      final firstAlert = [...schedule.today, ...schedule.tomorrow]
          .map((prayer) => prayer.at.subtract(const Duration(minutes: 10)))
          .firstWhere((at) => at.isAfter(now));

      await scheduler.reconcile(settings);
      expect(schedulingCalls, 60);
      final first = pending.values.skip(1).first;
      expect(
        first['payload'],
        'prayer-reminder:${firstAlert.millisecondsSinceEpoch}:10',
      );
      expect(first['timeZoneName'], 'Etc/UTC');

      await scheduler.reconcile(settings);
      expect(schedulingCalls, 60);

      await scheduler.reconcile(settings.withReminder(false));
      expect(pending.keys, [42]);
    },
  );
}

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../../core/errors/failure.dart';
import '../domain/prayer_settings.dart';
import 'prayer_time_calculator.dart';

class PrayerNotificationScheduler {
  PrayerNotificationScheduler(this._calculator, this._plugin);

  final PrayerTimeCalculator _calculator;
  final FlutterLocalNotificationsPlugin _plugin;
  Future<bool?>? _initialization;
  static const _tag = 'prayer-reminder:';

  bool get _isAndroid => defaultTargetPlatform == TargetPlatform.android;
  bool get _isIos => defaultTargetPlatform == TargetPlatform.iOS;

  Future<void> reconcile(
    PrayerSettings settings, {
    bool requestPermission = false,
  }) async {
    if (kIsWeb || !(_isAndroid || _isIos)) {
      if (settings.isEnabled) {
        throw const Failure('تذكيرات الصلاة متوفرة على أندرويد وآيفون.');
      }
      return;
    }

    try {
      await (_initialization ??= _plugin.initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings('ic_prayer_notification'),
          iOS: DarwinInitializationSettings(
            requestAlertPermission: false,
            requestBadgePermission: false,
            requestSoundPermission: false,
          ),
        ),
      ));
    } catch (_) {
      _initialization = null;
      rethrow;
    }

    final pending = (await _plugin.pendingNotificationRequests()).where(
      (entry) => entry.payload?.startsWith(_tag) ?? false,
    );
    final now = DateTime.now();
    final desired = settings.isEnabled && settings.place != null
        ? _alerts(settings, now)
        : <int, (PrayerTime, tz.TZDateTime)>{};
    final kept = <int>{};
    for (final entry in pending) {
      final alert = desired[entry.id];
      if (alert != null && entry.payload == _payload(alert.$2, settings)) {
        kept.add(entry.id);
      } else {
        await _plugin.cancel(id: entry.id);
      }
    }
    if (!settings.isEnabled) return;
    await _checkPermissions(requestPermission);

    for (final MapEntry(key: id, value: (prayer, at)) in desired.entries) {
      if (kept.contains(id) || !at.isAfter(DateTime.now())) continue;
      await _plugin.zonedSchedule(
        id: id,
        title: 'اقترب موعد صلاة ${prayer.name.label}',
        body: 'بقي ${settings.minutesBefore} دقائق على الأذان.',
        scheduledDate: tz.TZDateTime.from(at, tz.UTC),
        notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails(
            'prayer_reminders',
            'تذكيرات الصلاة',
            importance: Importance.high,
            priority: Priority.high,
          ),
          iOS: DarwinNotificationDetails(),
        ),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        payload: _payload(at, settings),
      );
    }
  }

  String _payload(tz.TZDateTime at, PrayerSettings settings) =>
      '$_tag${at.millisecondsSinceEpoch}:${settings.minutesBefore}';

  Map<int, (PrayerTime, tz.TZDateTime)> _alerts(
    PrayerSettings settings,
    DateTime now,
  ) {
    final date = _calculator.localDate(settings, now);
    final alerts = <int, (PrayerTime, tz.TZDateTime)>{};
    for (var offset = 0; offset <= 12 && alerts.length < 60; offset++) {
      final day = tz.TZDateTime(
        date.location,
        date.year,
        date.month,
        date.day + offset,
      );
      final ordinal = DateTime.utc(
        day.year,
        day.month,
        day.day,
      ).difference(DateTime.utc(1970)).inDays;
      for (final prayer in _calculator.timesForDate(settings, day)) {
        final at = tz.TZDateTime.from(
          prayer.at.subtract(Duration(minutes: settings.minutesBefore)),
          day.location,
        );
        if (at.isAfter(now) && alerts.length < 60) {
          alerts[1000000000 + ordinal * 5 + prayer.name.index] = (prayer, at);
        }
      }
    }
    return alerts;
  }

  Future<void> _checkPermissions(bool request) async {
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    final ios = _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
    if (_isAndroid && android != null) {
      if (request && await android.areNotificationsEnabled() != true) {
        await android.requestNotificationsPermission();
      }
      if (await android.areNotificationsEnabled() != true) {
        throw const Failure(
          'اسمح بالإشعارات من إعدادات الجهاز لتفعيل التذكير.',
        );
      }
      if (request && await android.canScheduleExactNotifications() != true) {
        await android.requestExactAlarmsPermission();
      }
      if (await android.canScheduleExactNotifications() != true) {
        throw const Failure('اسمح بالتنبيهات الدقيقة من إعدادات الجهاز.');
      }
    }
    if (_isIos && ios != null) {
      if (request && (await ios.checkPermissions())?.isEnabled != true) {
        await ios.requestPermissions(alert: true, sound: true);
      }
      if ((await ios.checkPermissions())?.isEnabled != true) {
        throw const Failure(
          'اسمح بالإشعارات من إعدادات الجهاز لتفعيل التذكير.',
        );
      }
    }
  }
}

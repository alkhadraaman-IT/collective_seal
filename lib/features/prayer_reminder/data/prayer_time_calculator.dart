import 'package:timezone/timezone.dart' as tz;

import '../domain/prayer_settings.dart';
import '../domain/prayer_times.dart';

class PrayerTimeCalculator {
  const PrayerTimeCalculator();

  PrayerSchedule schedule(PrayerSettings settings, DateTime now) {
    final date = localDate(settings, now);
    final tomorrow = tz.TZDateTime(
      date.location,
      date.year,
      date.month,
      date.day + 1,
    );
    return PrayerSchedule(
      today: timesForDate(settings, date),
      tomorrow: timesForDate(settings, tomorrow),
      nextDayStarts: tomorrow,
    );
  }

  tz.TZDateTime localDate(PrayerSettings settings, DateTime instant) =>
      tz.TZDateTime.from(instant, tz.getLocation(settings.place!.timezoneId));

  List<PrayerTime> timesForDate(PrayerSettings settings, tz.TZDateTime date) {
    final place = settings.place!;
    final times = calculatePrayerTimes(place, settings.calculationMethod, date);
    return [
      PrayerTime(
        PrayerName.fajr,
        tz.TZDateTime.from(times.fajr, date.location),
      ),
      PrayerTime(
        PrayerName.dhuhr,
        tz.TZDateTime.from(times.dhuhr, date.location),
      ),
      PrayerTime(PrayerName.asr, tz.TZDateTime.from(times.asr, date.location)),
      PrayerTime(
        PrayerName.maghrib,
        tz.TZDateTime.from(times.maghrib, date.location),
      ),
      PrayerTime(
        PrayerName.isha,
        tz.TZDateTime.from(times.isha, date.location),
      ),
    ];
  }
}

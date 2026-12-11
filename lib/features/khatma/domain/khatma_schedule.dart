import 'package:equatable/equatable.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../prayer_reminder/domain/prayer_settings.dart';
import '../../prayer_reminder/domain/prayer_times.dart';
import 'khatma.dart';

class KhatmaSchedule extends Equatable {
  const KhatmaSchedule({
    required this.city,
    required this.anchorDate,
    required this.firstStartUtc,
    required this.firstEndUtc,
  });

  factory KhatmaSchedule.forDate(
    PrayerPlace city,
    DateTime date,
    KhatmaType type,
  ) {
    final anchor = DateTime.utc(date.year, date.month, date.day);
    final nextDate = anchor.add(Duration(days: type.cycleDays));
    if (type == KhatmaType.monthly) {
      return KhatmaSchedule(
        city: city,
        anchorDate: anchor,
        firstStartUtc: anchor,
        firstEndUtc: nextDate,
      );
    }
    final location = tz.getLocation(city.timezoneId);
    return KhatmaSchedule(
      city: city,
      anchorDate: anchor,
      firstStartUtc: _maghrib(
        city,
        tz.TZDateTime(location, anchor.year, anchor.month, anchor.day),
      ),
      firstEndUtc: _maghrib(
        city,
        tz.TZDateTime(location, nextDate.year, nextDate.month, nextDate.day),
      ),
    );
  }

  static const version = 1;
  final PrayerPlace city;
  final DateTime anchorDate;
  final DateTime firstStartUtc;
  final DateTime firstEndUtc;

  DateTime civilDate(DateTime instant) {
    final local = tz.TZDateTime.from(instant, tz.getLocation(city.timezoneId));
    return DateTime.utc(local.year, local.month, local.day);
  }

  DateTime boundary(int index, KhatmaType type) {
    if (index == 0) return firstStartUtc;
    if (index == 1) return firstEndUtc;
    final date = anchorDate.add(Duration(days: index * type.cycleDays));
    return type == KhatmaType.monthly ? date : _maghrib(city, date);
  }

  static DateTime _maghrib(PrayerPlace city, DateTime date) =>
      calculatePrayerTimes(
        city,
        city.method,
        date,
        precision: true,
      ).maghrib.toUtc();

  @override
  List<Object> get props => [city, anchorDate, firstStartUtc, firstEndUtc];
}

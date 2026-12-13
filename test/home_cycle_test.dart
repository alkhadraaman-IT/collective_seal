import 'package:collective_seal/features/home/domain/home_state.dart';
import 'package:collective_seal/features/khatma/domain/khatma.dart';
import 'package:collective_seal/features/khatma/domain/khatma_schedule.dart';
import 'package:collective_seal/features/prayer_reminder/domain/prayer_settings.dart';
import 'package:adhan_dart/adhan_dart.dart' as adhan;
import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/data/latest_all.dart' as tz;

void main() {
  final start = DateTime.utc(2026, 12, 4, 12);

  Khatma group(KhatmaType type, [KhatmaSchedule? schedule]) => Khatma(
    id: 'group',
    name: 'ختمة الأصدقاء',
    type: type,
    gender: KhatmaGender.female,
    adminId: 'member',
    startDate: schedule?.firstStartUtc ?? start,
    schedule: schedule,
    joinCode: 'test',
    sync: KhatmaSync.synced,
  );

  test('weekly cycles roll at exact city Maghrib across a DST change', () {
    tz.initializeTimeZones();
    const city = PrayerPlace('London', 51.5072, -0.1276, 'Europe/London');
    final date = DateTime.utc(2026, 3, 27);
    final schedule = KhatmaSchedule.forDate(city, date, KhatmaType.weekly);
    final khatma = group(KhatmaType.weekly, schedule);
    DateTime maghrib(DateTime civilDate) => adhan.PrayerTimes(
      date: civilDate,
      coordinates: adhan.Coordinates(city.latitude, city.longitude),
      calculationParameters:
          adhan.CalculationMethodParameters.muslimWorldLeague(),
      precision: true,
    ).maghrib.toUtc();

    expect(schedule.firstStartUtc, maghrib(date));
    expect(schedule.firstEndUtc, maghrib(DateTime.utc(2026, 4, 3)));
    expect(HomeCycle.at(khatma, schedule.firstStartUtc).number, 1);
    expect(
      HomeCycle.at(
        khatma,
        schedule.firstEndUtc.subtract(const Duration(microseconds: 1)),
      ).number,
      1,
    );
    final second = HomeCycle.at(khatma, schedule.firstEndUtc);
    expect(second.number, 2);
    expect(second.end, maghrib(DateTime.utc(2026, 4, 10)));
    expect(HomeCycle.at(khatma, second.end).number, 3);
  });

  test('monthly creation preserves the 30-day UTC schedule', () {
    final date = DateTime.utc(2026, 3, 27);
    final schedule = KhatmaSchedule.forDate(
      const PrayerPlace('London', 51.5072, -0.1276, 'Europe/London'),
      date,
      KhatmaType.monthly,
    );
    final khatma = group(KhatmaType.monthly, schedule);
    expect(schedule.firstStartUtc, date);
    expect(schedule.firstEndUtc, DateTime.utc(2026, 4, 26));
    expect(HomeCycle.at(khatma, schedule.firstEndUtc).number, 2);
  });

  for (final (type, days) in [
    (KhatmaType.daily, 1),
    (KhatmaType.weekly, 7),
    (KhatmaType.monthly, 30),
  ]) {
    test('${type.name} advances at exactly $days days', () {
      final end = start.add(Duration(days: days));
      final early = HomeCycle.at(
        group(type),
        start.subtract(const Duration(hours: 1)),
      );
      final first = HomeCycle.at(
        group(type),
        end.subtract(const Duration(seconds: 1)),
      );
      final second = HomeCycle.at(group(type), end);

      expect(early.number, 0);
      expect(early.end, start);
      expect(first.number, 1);
      expect(first.remaining, const Duration(seconds: 1));
      expect(first.juzFor(0), 1);
      expect(first.juzFor(29), 30);
      expect(second.number, 2);
      expect(second.juzFor(0), 2);
      expect(second.juzFor(29), 1);
      expect(second.remaining, Duration(days: days));
      expect(
        HomeCycle.at(group(type), start.add(Duration(days: days * 30))).number,
        31,
      );
    });
  }
}

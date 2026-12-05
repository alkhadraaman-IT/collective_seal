import 'package:equatable/equatable.dart';

enum PrayerCalculationMethod {
  muslimWorldLeague,
  jordan,
  egyptian,
  ummAlQura,
  karachi,
  northAmerica,
}

class PrayerPlace extends Equatable {
  const PrayerPlace(
    this.cityName,
    this.latitude,
    this.longitude,
    this.timezoneId, [
    this.method = PrayerCalculationMethod.muslimWorldLeague,
  ]);

  final String cityName;
  final double latitude;
  final double longitude;
  final String timezoneId;
  final PrayerCalculationMethod method;

  @override
  List<Object> get props => [cityName, latitude, longitude, timezoneId, method];
}

class PrayerSettings extends Equatable {
  const PrayerSettings({
    this.isEnabled = false,
    this.minutesBefore = 10,
    this.place,
    this.calculationMethod = PrayerCalculationMethod.muslimWorldLeague,
  });

  final bool isEnabled;
  final int minutesBefore;
  final PrayerPlace? place;
  final PrayerCalculationMethod calculationMethod;

  double? get locationLat => place?.latitude;
  double? get locationLng => place?.longitude;
  String? get cityName => place?.cityName;

  PrayerSettings withPlace(PrayerPlace value) => PrayerSettings(
    isEnabled: isEnabled,
    minutesBefore: minutesBefore,
    place: value,
    calculationMethod: value.method,
  );

  PrayerSettings withReminder(bool enabled) => PrayerSettings(
    isEnabled: enabled,
    minutesBefore: minutesBefore,
    place: place,
    calculationMethod: calculationMethod,
  );

  @override
  List<Object?> get props => [
    isEnabled,
    minutesBefore,
    place,
    calculationMethod,
  ];
}

enum PrayerName {
  fajr('الفجر'),
  dhuhr('الظهر'),
  asr('العصر'),
  maghrib('المغرب'),
  isha('العشاء');

  const PrayerName(this.label);
  final String label;
}

class PrayerTime extends Equatable {
  const PrayerTime(this.name, this.at);

  final PrayerName name;
  final DateTime at;

  @override
  List<Object> get props => [name, at];
}

class PrayerSchedule {
  const PrayerSchedule({
    required this.today,
    required this.tomorrow,
    required this.nextDayStarts,
  });

  final List<PrayerTime> today;
  final List<PrayerTime> tomorrow;
  final DateTime nextDayStarts;

  PrayerTime? nextAfter(DateTime instant) => [
    ...today,
    ...tomorrow,
  ].where((time) => time.at.isAfter(instant)).firstOrNull;
}

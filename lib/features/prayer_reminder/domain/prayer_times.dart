import 'package:adhan_dart/adhan_dart.dart' as adhan;

import 'prayer_settings.dart';

adhan.PrayerTimes calculatePrayerTimes(
  PrayerPlace place,
  PrayerCalculationMethod method,
  DateTime date, {
  bool precision = false,
}) {
  final params = switch (method) {
    PrayerCalculationMethod.muslimWorldLeague =>
      adhan.CalculationMethodParameters.muslimWorldLeague(),
    PrayerCalculationMethod.jordan =>
      adhan.CalculationMethodParameters.jordan(),
    PrayerCalculationMethod.egyptian =>
      adhan.CalculationMethodParameters.egyptian(),
    PrayerCalculationMethod.ummAlQura =>
      adhan.CalculationMethodParameters.ummAlQura(),
    PrayerCalculationMethod.karachi =>
      adhan.CalculationMethodParameters.karachi(),
    PrayerCalculationMethod.northAmerica =>
      adhan.CalculationMethodParameters.northAmerica(),
  };
  params.polarCircleResolution = adhan.PolarCircleResolution.aqrabBalad;
  return adhan.PrayerTimes(
    coordinates: adhan.Coordinates(place.latitude, place.longitude),
    date: date,
    precision: precision,
    calculationParameters: params,
  );
}

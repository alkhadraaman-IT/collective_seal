import 'package:flutter/foundation.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:geolocator/geolocator.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../../core/errors/failure.dart';
import '../domain/prayer_cities.dart';
import '../domain/prayer_settings.dart';

class PrayerLocationDataSource {
  const PrayerLocationDataSource();

  Future<PrayerPlace> locate() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw const Failure('فعّل خدمة الموقع أو اختر مدينتك من القائمة.');
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission != LocationPermission.always &&
        permission != LocationPermission.whileInUse) {
      throw const Failure(
        'لم يُسمح بالوصول إلى الموقع. اختر مدينتك من القائمة.',
      );
    }

    const timeLimit = Duration(seconds: 20);
    final locationSettings =
        !kIsWeb && defaultTargetPlatform == TargetPlatform.android
        ? AndroidSettings(
            forceLocationManager: true,
            accuracy: LocationAccuracy.high,
            timeLimit: timeLimit,
          )
        : const LocationSettings(
            accuracy: LocationAccuracy.high,
            timeLimit: timeLimit,
          );
    final position = await Geolocator.getCurrentPosition(
      locationSettings: locationSettings,
    );
    PrayerPlace? nearest;
    var distance = 50000.0;
    for (final city in prayerCities.values.expand((cities) => cities)) {
      final meters = Geolocator.distanceBetween(
        position.latitude,
        position.longitude,
        city.latitude,
        city.longitude,
      );
      if (meters < distance) {
        nearest = city;
        distance = meters;
      }
    }
    final zone =
        nearest?.timezoneId ??
        (await FlutterTimezone.getLocalTimezone()).identifier;
    tz.getLocation(zone);
    final regionalCity = prayerCities.values
        .expand((cities) => cities)
        .where((city) => city.timezoneId == zone)
        .firstOrNull;
    return PrayerPlace(
      nearest?.cityName ?? 'موقعي الحالي',
      position.latitude,
      position.longitude,
      zone,
      regionalCity?.method ?? PrayerCalculationMethod.muslimWorldLeague,
    );
  }
}

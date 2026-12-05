import 'package:dartz/dartz.dart';

import '../../../core/errors/failure.dart';
import 'prayer_settings.dart';

abstract interface class PrayerRepository {
  Stream<Either<Failure, PrayerSettings>> watchSettings();
  Either<Failure, PrayerSchedule> getTimes(
    PrayerSettings settings,
    DateTime now,
  );
  Future<Either<Failure, PrayerPlace>> getDeviceLocation();
  Future<Either<Failure, Unit>> updateSettings(
    PrayerSettings settings, {
    required bool requestPermission,
  });
  Future<Either<Failure, Unit>> refreshReminders();
}

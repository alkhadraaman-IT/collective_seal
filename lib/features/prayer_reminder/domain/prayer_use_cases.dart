import 'package:dartz/dartz.dart';

import '../../../core/errors/failure.dart';
import '../../../core/utils/app_logger.dart';
import 'prayer_repository.dart';
import 'prayer_settings.dart';

class GetPrayerTimesUseCase {
  const GetPrayerTimesUseCase(this._repository);
  final PrayerRepository _repository;

  Either<Failure, PrayerSchedule> call(PrayerSettings settings, DateTime now) {
    AppLogger.log('🚀 Executing: GetPrayerTimesUseCase');
    return _repository.getTimes(settings, now);
  }
}

class UpdatePrayerSettingsUseCase {
  const UpdatePrayerSettingsUseCase(this._repository);
  final PrayerRepository _repository;

  Future<Either<Failure, Unit>> call(
    PrayerSettings settings, {
    bool requestPermission = false,
  }) async {
    AppLogger.log('🚀 Executing: UpdatePrayerSettingsUseCase');
    if (settings.minutesBefore < 0 ||
        settings.minutesBefore > 60 ||
        settings.place == null) {
      return const Left(Failure('تحقق من الموقع ووقت التذكير.'));
    }
    return _repository.updateSettings(
      settings,
      requestPermission: requestPermission,
    );
  }
}

class WatchPrayerSettingsUseCase {
  const WatchPrayerSettingsUseCase(this._repository);
  final PrayerRepository _repository;

  Stream<Either<Failure, PrayerSettings>> call() {
    AppLogger.log('🚀 Executing: WatchPrayerSettingsUseCase');
    return _repository.watchSettings();
  }
}

class GetPrayerLocationUseCase {
  const GetPrayerLocationUseCase(this._repository);
  final PrayerRepository _repository;

  Future<Either<Failure, PrayerPlace>> call() {
    AppLogger.log('🚀 Executing: GetPrayerLocationUseCase');
    return _repository.getDeviceLocation();
  }
}

class RefreshPrayerRemindersUseCase {
  const RefreshPrayerRemindersUseCase(this._repository);
  final PrayerRepository _repository;

  Future<Either<Failure, Unit>> call() {
    AppLogger.log('🚀 Executing: RefreshPrayerRemindersUseCase');
    return _repository.refreshReminders();
  }
}

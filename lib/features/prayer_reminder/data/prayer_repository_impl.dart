import 'package:dartz/dartz.dart';

import '../../../core/errors/failure.dart';
import '../../../core/utils/app_logger.dart';
import '../domain/prayer_repository.dart';
import '../domain/prayer_settings.dart';
import 'prayer_local_data_source.dart';
import 'prayer_location_data_source.dart';
import 'prayer_notification_scheduler.dart';
import 'prayer_time_calculator.dart';

class PrayerRepositoryImpl implements PrayerRepository {
  PrayerRepositoryImpl(
    this._local,
    this._locations,
    this._calculator,
    this._scheduler,
  );

  final PrayerLocalDataSource _local;
  final PrayerLocationDataSource _locations;
  final PrayerTimeCalculator _calculator;
  final PrayerNotificationScheduler _scheduler;
  Future<void> _notificationWork = Future.value();

  @override
  Stream<Either<Failure, PrayerSettings>> watchSettings() async* {
    try {
      await for (final settings in _local.watch()) {
        yield Right(settings);
      }
    } catch (error) {
      AppLogger.log('PrayerRepository.watchSettings: read failed');
      yield const Left(Failure('تعذّر تحميل إعدادات الصلاة.'));
    }
  }

  @override
  Either<Failure, PrayerSchedule> getTimes(
    PrayerSettings settings,
    DateTime now,
  ) {
    try {
      return Right(_calculator.schedule(settings, now));
    } catch (error) {
      AppLogger.log('PrayerRepository.getTimes: calculation failed');
      return const Left(Failure('تعذّر حساب مواقيت الصلاة لهذا الموقع.'));
    }
  }

  @override
  Future<Either<Failure, PrayerPlace>> getDeviceLocation() async {
    try {
      return Right(await _locations.locate());
    } on Failure catch (failure) {
      return Left(failure);
    } catch (error) {
      AppLogger.log('PrayerRepository.getDeviceLocation: location unavailable');
      return const Left(Failure('تعذّر تحديد موقعك. اختر مدينتك من القائمة.'));
    }
  }

  @override
  Future<Either<Failure, Unit>> updateSettings(
    PrayerSettings settings, {
    required bool requestPermission,
  }) => _queue(() async {
    try {
      final place = settings.place!;
      if (!place.latitude.isFinite ||
          place.latitude.abs() > 90 ||
          !place.longitude.isFinite ||
          place.longitude.abs() > 180) {
        throw const Failure('إحداثيات الموقع غير صالحة.');
      }
      _calculator.localDate(settings, DateTime.now());
      await _local.save(settings);
    } on Failure catch (failure) {
      return Left(failure);
    } catch (error) {
      AppLogger.log('PrayerRepository.updateSettings: save failed');
      return const Left(Failure('تعذّر حفظ إعدادات الصلاة.'));
    }
    return _reconcile(settings, requestPermission: requestPermission);
  });

  @override
  Future<Either<Failure, Unit>> refreshReminders() => _queue(() async {
    try {
      final settings = await _local.read();
      if (settings.place == null) return const Right(unit);
      return await _reconcile(settings);
    } catch (error) {
      AppLogger.log('PrayerRepository.refreshReminders: read failed');
      return const Left(Failure('تعذّر قراءة إعدادات التذكير.'));
    }
  });

  Future<Either<Failure, Unit>> _queue(
    Future<Either<Failure, Unit>> Function() action,
  ) {
    final result = _notificationWork.then((_) => action());
    _notificationWork = result.then<void>(
      (_) {},
      onError: (Object _, StackTrace _) {},
    );
    return result;
  }

  Future<Either<Failure, Unit>> _reconcile(
    PrayerSettings settings, {
    bool requestPermission = false,
  }) async {
    try {
      await _scheduler.reconcile(
        settings,
        requestPermission: requestPermission,
      );
      AppLogger.log('PrayerRepository: notification queue updated');
      return const Right(unit);
    } on Failure catch (failure) {
      return Left(failure);
    } catch (error) {
      AppLogger.log('PrayerRepository: notification scheduling failed');
      return const Left(Failure('تعذّر تحديث تنبيهات الصلاة. حاول مرة أخرى.'));
    }
  }
}

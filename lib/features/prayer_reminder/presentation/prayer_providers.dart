import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:get_it/get_it.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/errors/failure.dart';
import '../../../core/utils/app_logger.dart';
import '../domain/prayer_settings.dart';
import '../domain/prayer_use_cases.dart';

part 'prayer_providers.g.dart';

@riverpod
WatchPrayerSettingsUseCase watchPrayerSettingsUseCase(Ref ref) => GetIt.I();

@riverpod
GetPrayerTimesUseCase getPrayerTimesUseCase(Ref ref) => GetIt.I();

@riverpod
GetPrayerLocationUseCase getPrayerLocationUseCase(Ref ref) => GetIt.I();

@riverpod
UpdatePrayerSettingsUseCase updatePrayerSettingsUseCase(Ref ref) => GetIt.I();

@riverpod
RefreshPrayerRemindersUseCase refreshPrayerRemindersUseCase(Ref ref) =>
    GetIt.I();

@riverpod
Stream<PrayerSettings> prayerSettings(Ref ref) => ref
    .watch(watchPrayerSettingsUseCaseProvider)()
    .map(
      (result) =>
          result.fold((failure) => throw failure, (settings) => settings),
    );

@riverpod
Future<PrayerSchedule> prayerSchedule(Ref ref, PrayerSettings settings) async =>
    ref
        .watch(getPrayerTimesUseCaseProvider)(settings, DateTime.now())
        .fold((failure) => throw failure, (schedule) => schedule);

@Riverpod(keepAlive: true)
class PrayerActions extends _$PrayerActions {
  Future<Either<Failure, Unit>> Function()? _retryAction;

  @override
  FutureOr<void> build() {
    AppLogger.log('PrayerActions: initialized');
  }

  Future<void> chooseCity(PrayerSettings settings, PrayerPlace city) => _run(
    () =>
        ref.read(updatePrayerSettingsUseCaseProvider)(settings.withPlace(city)),
  );

  Future<void> useDeviceLocation(PrayerSettings settings) => _run(() async {
    final update = ref.read(updatePrayerSettingsUseCaseProvider);
    final location = await ref.read(getPrayerLocationUseCaseProvider)();
    return location.fold(
      (failure) async => Left(failure),
      (place) => update(settings.withPlace(place)),
    );
  });

  Future<void> setReminder(PrayerSettings settings, bool enabled) => _run(
    () => ref.read(updatePrayerSettingsUseCaseProvider)(
      settings.withReminder(enabled),
      requestPermission: enabled,
    ),
  );

  Future<void> refresh() => _run(
    () => ref.read(refreshPrayerRemindersUseCaseProvider)(),
    refresh: true,
  );

  Future<void> retry(PrayerSettings settings) {
    final action = _retryAction;
    return action == null
        ? setReminder(settings, settings.isEnabled)
        : _run(action);
  }

  Future<void> _run(
    Future<Either<Failure, Unit>> Function() action, {
    bool refresh = false,
  }) async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    AppLogger.log('PrayerActions: updating');
    final result = await AsyncValue.guard(() async {
      (await action()).fold((failure) => throw failure, (_) {});
    });
    if (!ref.mounted) return;
    _retryAction = result.hasError && !refresh ? action : null;
    state = result;
    AppLogger.log(
      state.hasError ? 'PrayerActions: failed' : 'PrayerActions: ready',
    );
  }
}

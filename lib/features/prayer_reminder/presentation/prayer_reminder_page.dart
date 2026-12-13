import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/theme/app_colors.dart';
import '../domain/prayer_settings.dart';
import 'prayer_city_picker.dart';
import 'prayer_panels.dart';
import 'prayer_providers.dart';
import 'prayer_schedule_view.dart';

class PrayerReminderPage extends ConsumerStatefulWidget {
  const PrayerReminderPage({super.key});

  @override
  ConsumerState<PrayerReminderPage> createState() => _PrayerReminderPageState();
}

class _PrayerReminderPageState extends ConsumerState<PrayerReminderPage> {
  late final Timer _ticker;
  DateTime _now = DateTime.now();

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      final now = DateTime.now();
      final settings = ref.read(prayerSettingsProvider).value;
      if (settings?.place != null) {
        final provider = prayerScheduleProvider(settings!);
        final ends = ref.read(provider).value?.nextDayStarts;
        if (ends != null && !now.isBefore(ends)) ref.invalidate(provider);
      }
      setState(() => _now = now);
    });
  }

  @override
  void dispose() {
    _ticker.cancel();
    super.dispose();
  }

  Future<void> _selectCity(PrayerSettings settings) async {
    final city = await showPrayerCityPicker(context);
    if (mounted && city != null) {
      await ref.read(prayerActionsProvider.notifier).chooseCity(settings, city);
    }
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(prayerSettingsProvider);
    final action = ref.watch(prayerActionsProvider);
    final colors = context.colors;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: colors.header,
        foregroundColor: colors.onHeader,
        centerTitle: true,
        title: const Text('مذكرة الصلاة'),
      ),
      body: SafeArea(
        child: settings.when(
          loading: () => const PrayerSkeleton(),
          error: (error, _) => PrayerLoadError(
            error: error,
            retry: () => ref.invalidate(prayerSettingsProvider),
          ),
          data: (settings) => _content(settings, action),
        ),
      ),
    );
  }

  Widget _content(PrayerSettings settings, AsyncValue<void> action) {
    final colors = context.colors;
    final controller = ref.read(prayerActionsProvider.notifier);
    final schedule = settings.place == null
        ? null
        : ref.watch(prayerScheduleProvider(settings));
    return ListView(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      children: [
        Row(
          children: [
            Expanded(
              child: TextButton.icon(
                onPressed: action.isLoading
                    ? null
                    : () => _selectCity(settings),
                icon: SvgPicture.asset(
                  'assets/prayer_reminder/location.svg',
                  colorFilter: ColorFilter.mode(
                    colors.primary,
                    BlendMode.srcIn,
                  ),
                ),
                label: Text(settings.cityName ?? 'اختر مدينتك'),
              ),
            ),
            IconButton(
              tooltip: 'استخدم موقعي الحالي',
              onPressed: action.isLoading
                  ? null
                  : () => controller.useDeviceLocation(settings),
              icon: const Icon(Icons.my_location),
            ),
          ],
        ),
        if (action.isLoading) const LinearProgressIndicator(),
        if (action.hasError)
          PrayerLoadError(
            error: action.error!,
            retry: () => controller.retry(settings),
          ),
        if (schedule == null)
          const PrayerPanel(
            child: Text('اختر مدينتك أو استخدم موقعك لعرض مواقيت الصلاة.'),
          )
        else ...[
          schedule.when(
            loading: () => const PrayerSkeleton(),
            error: (error, _) => PrayerLoadError(
              error: error,
              retry: () => ref.invalidate(prayerScheduleProvider(settings)),
            ),
            data: (schedule) =>
                PrayerScheduleView(schedule: schedule, now: _now),
          ),
          SwitchListTile(
            title: const Text('إشعارات قبل الأذان'),
            subtitle: Text('${settings.minutesBefore} دقائق قبل الأذان'),
            value: settings.isEnabled,
            onChanged: action.isLoading
                ? null
                : (enabled) => controller.setReminder(settings, enabled),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
            child: Text(
              'المواقيت متاحة دون اتصال',
              style: TextStyle(color: colors.muted, fontSize: 12.sp),
            ),
          ),
        ],
      ],
    );
  }
}

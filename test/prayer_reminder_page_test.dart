import 'package:collective_seal/core/theme/app_theme.dart';
import 'package:collective_seal/features/prayer_reminder/domain/prayer_cities.dart';
import 'package:collective_seal/features/prayer_reminder/domain/prayer_settings.dart';
import 'package:collective_seal/features/prayer_reminder/presentation/prayer_providers.dart';
import 'package:collective_seal/features/prayer_reminder/presentation/prayer_reminder_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'renders the Arabic prayer journal and opens the offline city list',
    (tester) async {
      tester.view.physicalSize = const Size(390, 884);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final settings = const PrayerSettings().withPlace(
        prayerCities['الأردن']!.first,
      );
      final now = DateTime.now();
      final schedule = PrayerSchedule(
        today: [
          for (final name in PrayerName.values)
            PrayerTime(name, now.add(Duration(minutes: 30 + name.index * 60))),
        ],
        tomorrow: const [],
        nextDayStarts: now.add(const Duration(hours: 12)),
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            prayerSettingsProvider.overrideWith(
              (ref) => Stream.value(settings),
            ),
            prayerScheduleProvider(settings)
                .overrideWith((ref) async => schedule),
          ],
          child: ScreenUtilInit(
            designSize: const Size(390, 884),
            builder: (_, _) => MaterialApp(
              theme: AppTheme.light(),
              locale: const Locale('ar'),
              supportedLocales: const [Locale('ar')],
              localizationsDelegates: GlobalMaterialLocalizations.delegates,
              home: const PrayerReminderPage(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final title = tester.element(find.text('مذكرة الصلاة'));
      expect(Directionality.of(title), TextDirection.rtl);
      expect(find.text('الصلاة القادمة'), findsOneWidget);
      expect(find.text('10 دقائق قبل الأذان'), findsOneWidget);
      expect(find.byType(SvgPicture), findsNWidgets(6));

      await tester.tap(find.text('عمّان'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('الأردن'));
      await tester.pumpAndSettle();
      expect(find.text('إربد'), findsOneWidget);
      expect(find.text('العقبة'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}

import 'package:collective_seal/features/home/domain/home_state.dart';
import 'package:collective_seal/features/home/presentation/home_notifier.dart';
import 'package:collective_seal/features/prayer_reminder/domain/prayer_settings.dart';
import 'package:collective_seal/features/prayer_reminder/presentation/prayer_providers.dart';
import 'package:collective_seal/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _GuestHome extends Home {
  @override
  Stream<HomeState> build() => Stream.value(const HomeState());
}

void main() {
  testWidgets('creation form is RTL and displays a fixed capacity', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 884);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          homeProvider.overrideWith(_GuestHome.new),
          prayerSettingsProvider.overrideWith(
            (ref) => Stream.value(const PrayerSettings()),
          ),
        ],
        child: const MyApp(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('إنشاء ختمة'));
    await tester.pumpAndSettle();

    final title = tester.element(find.text('إنشاء ختمة'));
    expect(Directionality.of(title), TextDirection.rtl);
    expect(find.text('30 عضواً (ختمة كاملة)'), findsOneWidget);
    expect(find.byTooltip('زيادة'), findsNothing);
    expect(find.byTooltip('إنقاص'), findsNothing);
    final submit = find.text('إنشاء الختمة');
    await tester.scrollUntilVisible(
      submit,
      200,
      scrollable: find.byWidgetPredicate(
        (widget) =>
            widget is Scrollable && widget.axisDirection == AxisDirection.down,
      ),
    );
    await tester.tap(submit);
    await tester.pumpAndSettle();
    expect(find.text('أدخل اسم الختمة.'), findsOneWidget);
    expect(find.text('اختر مدينة لحساب وقت المغرب.'), findsOneWidget);

    await tester.tap(find.byTooltip('رجوع'));
    await tester.pumpAndSettle();
    expect(find.text('إنشاء الختمة'), findsNothing);
  });
}

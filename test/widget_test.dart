import 'package:collective_seal/features/home/domain/home_state.dart';
import 'package:collective_seal/features/home/presentation/home_notifier.dart';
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
        overrides: [homeProvider.overrideWith(_GuestHome.new)],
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
    await tester.tap(find.text('إنشاء الختمة'));
    await tester.pumpAndSettle();
    expect(find.text('أدخل اسم الختمة.'), findsOneWidget);

    await tester.tap(find.byTooltip('رجوع'));
    await tester.pumpAndSettle();
    expect(find.text('إنشاء الختمة'), findsNothing);
  });
}

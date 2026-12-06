import 'package:collective_seal/core/router/app_router.dart';
import 'package:collective_seal/features/account/domain/account_profile.dart';
import 'package:collective_seal/features/account/presentation/account_notifier.dart';
import 'package:collective_seal/features/home/domain/home_state.dart';
import 'package:collective_seal/features/home/presentation/home_notifier.dart';
import 'package:collective_seal/features/stats/domain/stats_state.dart';
import 'package:collective_seal/features/stats/presentation/stats_notifier.dart';
import 'package:collective_seal/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _Home extends Home {
  @override
  Stream<HomeState> build() => Stream.value(const HomeState());
}

class _Account extends Account {
  @override
  Stream<AccountProfile> build() => Stream.value(
    const AccountProfile(name: 'أحمد', email: 'account@example.com'),
  );
}

class _Stats extends Stats {
  @override
  Stream<StatsState> build() => Stream.value(
    const StatsState(
      months: [(year: 2026, month: 12, total: 5)],
      completed: 1,
      read: 5,
      active: 1,
      onTime: 1,
      assigned: 2,
      pending: true,
      completeHistory: true,
    ),
  );
}

void main() {
  testWidgets('statistics and account menu entries open their own routes', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 932);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          homeProvider.overrideWith(_Home.new),
          accountProvider.overrideWith(_Account.new),
          statsProvider.overrideWith(_Stats.new),
        ],
        child: const MyApp(),
      ),
    );
    await tester.pumpAndSettle();
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    Future<void> tap(String label) async {
      final item = find.text(label);
      await tester.ensureVisible(item);
      await tester.tap(item);
      await tester.pumpAndSettle();
    }

    await tap('الإحصاءات');
    expect(find.text('إحصاءاتي'), findsOneWidget);
    expect(find.text('أجزاء قرأتها'), findsOneWidget);
    expect(find.byTooltip('قراءات بانتظار المزامنة'), findsOneWidget);
    navigator.pop();
    await tester.pumpAndSettle();

    navigator.pushNamed(AppRouter.account);
    await tester.pumpAndSettle();
    await tap('إحصاءاتي');
    expect(find.text('إحصاءاتي'), findsOneWidget);
    await tap('حسابي');
    expect(find.text('أحمد'), findsOneWidget);
    for (final title in ['المظهر', 'المساعدة']) {
      await tap(title);
      expect(find.text('قريبًا'), findsOneWidget);
      expect(find.text(title), findsOneWidget);
      navigator.pop();
      await tester.pumpAndSettle();
    }
  });
}

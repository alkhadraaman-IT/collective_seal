import 'package:collective_seal/core/errors/failure.dart';
import 'package:collective_seal/core/router/app_router.dart';
import 'package:collective_seal/core/theme/app_colors.dart';
import 'package:collective_seal/core/theme/domain/theme_preference.dart';
import 'package:collective_seal/core/theme/presentation/theme_mode_notifier.dart';
import 'package:collective_seal/features/account/domain/account_profile.dart';
import 'package:collective_seal/features/account/presentation/account_notifier.dart';
import 'package:collective_seal/features/home/domain/home_state.dart';
import 'package:collective_seal/features/home/presentation/home_notifier.dart';
import 'package:collective_seal/features/stats/domain/stats_state.dart';
import 'package:collective_seal/features/stats/presentation/stats_notifier.dart';
import 'package:collective_seal/main.dart';
import 'package:dartz/dartz.dart';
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

class _ThemeRepository implements ThemePreferenceRepository {
  ThemePreference preference = ThemePreference.system;

  @override
  Future<Either<Failure, ThemePreference>> load() async => Right(preference);

  @override
  Future<Either<Failure, Unit>> save(ThemePreference preference) async {
    this.preference = preference;
    return const Right(unit);
  }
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
    await tap('المظهر');
    expect(find.text('حسب النظام'), findsOneWidget);
    navigator.pop();
    await tester.pumpAndSettle();
    await tap('المساعدة');
    expect(find.text('قريبًا'), findsOneWidget);
    expect(find.text('المساعدة'), findsOneWidget);
  });

  testWidgets('appearance applies the chosen mode and follows system changes', (
    tester,
  ) async {
    final platform = tester.binding.platformDispatcher;
    platform.platformBrightnessTestValue = Brightness.light;
    addTearDown(platform.clearPlatformBrightnessTestValue);
    final repository = _ThemeRepository();
    final container = ProviderContainer.test(
      overrides: [
        homeProvider.overrideWith(_Home.new),
        accountProvider.overrideWith(_Account.new),
        saveThemePreferenceProvider.overrideWithValue(
          SaveThemePreference(repository),
        ),
      ],
    );
    Future<void> startApp(int revision) async {
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MyApp(key: ValueKey(revision)),
        ),
      );
      await tester.pumpAndSettle();
    }

    Brightness brightnessOf(String label) =>
        Theme.of(tester.element(find.text(label))).brightness;

    await startApp(0);
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    navigator.pushNamed(AppRouter.account);
    await tester.pumpAndSettle();
    final appearance = find.text('المظهر');
    await tester.ensureVisible(appearance);
    await tester.tap(appearance);
    await tester.pumpAndSettle();

    const system = 'حسب النظام';
    const dark = 'داكن';
    const light = 'فاتح';
    expect(
      Directionality.of(tester.element(find.text(system))),
      TextDirection.rtl,
    );
    expect(brightnessOf(system), Brightness.light);
    platform.platformBrightnessTestValue = Brightness.dark;
    await tester.pumpAndSettle();
    expect(brightnessOf(system), Brightness.dark);

    await tester.tap(find.text(light));
    await tester.pumpAndSettle();
    expect(repository.preference, ThemePreference.light);
    expect(brightnessOf(light), Brightness.light);
    await tester.tap(find.text(dark));
    await tester.pumpAndSettle();
    expect(repository.preference, ThemePreference.dark);
    expect(
      tester.element(find.text(dark)).colors.background,
      AppColors.dark.background,
    );
    platform.platformBrightnessTestValue = Brightness.light;
    await tester.pumpAndSettle();
    expect(brightnessOf(dark), Brightness.dark);
    expect(
      tester
          .widgetList<RadioListTile<ThemeMode>>(
            find.byType(RadioListTile<ThemeMode>),
          )
          .singleWhere((tile) => tile.selected)
          .value,
      ThemeMode.dark,
    );

    await tester.tap(find.text(system));
    await tester.pumpAndSettle();
    expect(repository.preference, ThemePreference.system);
    expect(brightnessOf(system), Brightness.light);
    await tester.tap(find.text(dark));
    await tester.pumpAndSettle();
    await startApp(1);
    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.dark,
    );
  });
}

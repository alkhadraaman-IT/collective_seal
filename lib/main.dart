import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/auth/sign_in_for_khatma.dart';
import 'core/di/injection_container.dart';
import 'core/notifications/push_notifications.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/domain/theme_preference.dart';
import 'core/theme/presentation/theme_mode_notifier.dart';
import 'core/utils/app_logger.dart';
import 'features/account/presentation/appearance_page.dart';
import 'features/prayer_reminder/presentation/prayer_reminder_lifecycle.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  final saved = await services<LoadThemePreference>()();
  final initial = saved.fold((failure) {
    AppLogger.log(
      'Theme preference unavailable at startup: ${failure.message}',
    );
    return ThemePreference.system;
  }, (preference) => preference);
  runApp(
    ProviderScope(
      overrides: [initialThemePreferenceProvider.overrideWithValue(initial)],
      child: const _SessionScope(),
    ),
  );
  if (services.isRegistered<PushNotifications>()) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      services<PushNotifications>().start();
    });
  }
}

class _SessionScope extends StatefulWidget {
  const _SessionScope();

  @override
  State<_SessionScope> createState() => _SessionScopeState();
}

class _SessionScopeState extends State<_SessionScope> {
  StreamSubscription<String?>? _subscription;
  String? _uid;
  int _revision = 0;

  @override
  void initState() {
    super.initState();
    if (!services.isRegistered<SignInForKhatma>()) return;
    _subscription = services<SignInForKhatma>().sessions.listen((uid) {
      final previous = _uid;
      _uid = uid;
      if (previous != null && previous != uid) {
        setState(() => _revision++);
      }
    });
  }

  @override
  void dispose() {
    unawaited(_subscription?.cancel());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      MyApp._session(key: ValueKey(_revision));
}

// Start an independent container so replacing an auth session still disposes
// its providers. Device settings are owned by the ProviderScope in main.
class _SessionProviders extends StatefulWidget {
  const _SessionProviders({required this.child});

  final Widget child;

  @override
  State<_SessionProviders> createState() => _SessionProvidersState();
}

class _SessionProvidersState extends State<_SessionProviders> {
  final _container = ProviderContainer();

  @override
  void dispose() {
    _container.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => UncontrolledProviderScope(
    container: _container,
    child: PrayerReminderLifecycle(child: widget.child),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key}) : _isolateSession = false;

  const MyApp._session({super.key}) : _isolateSession = true;

  final bool _isolateSession;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(appThemeModeProvider.select((state) => state.mode));
    final appProviders = ProviderScope.containerOf(context, listen: false);
    bool shouldScale() {
      final view = View.of(context);
      return view.physicalSize.width / view.devicePixelRatio <= 520;
    }

    return ScreenUtilInit(
      designSize: const Size(390, 884),
      minTextAdapt: true,
      splitScreenMode: true,
      enableScaleWH: shouldScale,
      enableScaleText: shouldScale,
      builder: (context, child) => MaterialApp(
        title: 'ختمة',
        debugShowCheckedModeBanner: false,
        locale: const Locale('ar'),
        supportedLocales: const [Locale('ar')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        themeMode: mode,
        routes: AppRouter.routesWithAppearance(
          appearanceBuilder: _isolateSession
              ? (_) => UncontrolledProviderScope(
                  container: appProviders,
                  child: const AppearancePage(),
                )
              : null,
        ),
        builder: _isolateSession
            ? (_, child) => _SessionProviders(child: child!)
            : null,
      ),
    );
  }
}

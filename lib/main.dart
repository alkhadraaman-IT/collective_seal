import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/auth/sign_in_for_khatma.dart';
import 'core/di/injection_container.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/prayer_reminder/presentation/prayer_reminder_lifecycle.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const _SessionScope());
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
  Widget build(BuildContext context) => ProviderScope(
    key: ValueKey(_revision),
    child: const PrayerReminderLifecycle(child: MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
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
        routes: AppRouter.routes,
      ),
    );
  }
}

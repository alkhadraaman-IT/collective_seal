import 'package:collective_seal/core/errors/failure.dart';
import 'package:collective_seal/core/theme/app_theme.dart';
import 'package:collective_seal/features/account/domain/account_profile.dart';
import 'package:collective_seal/features/account/domain/account_use_cases.dart';
import 'package:collective_seal/features/account/presentation/account_notifier.dart';
import 'package:collective_seal/features/account/presentation/account_page.dart';
import 'package:dartz/dartz.dart' show Either, right;
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

class _Repository implements AccountRepository {
  int retries = 0;
  bool signedOut = false;

  @override
  Stream<Either<Failure, AccountProfile>> watch() => Stream.value(
    right(const AccountProfile(name: 'أحمد محمود', email: 'ahmad@example.com')),
  );

  @override
  Future<Either<Failure, AccountSignOut>> signOut({
    required bool discardPending,
  }) async {
    signedOut = discardPending;
    return right(
      discardPending
          ? AccountSignOut.signedOut
          : AccountSignOut.confirmationRequired,
    );
  }

  @override
  Future<void> retrySync() async => retries++;
}

void main() {
  testWidgets('account links and both pending sign-out actions work', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 884);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final repository = _Repository();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          watchAccountProvider.overrideWithValue(
            WatchAccountUseCase(repository),
          ),
          signOutAccountProvider.overrideWithValue(
            SignOutAccountUseCase(repository),
          ),
          retryAccountSyncProvider.overrideWithValue(
            RetryAccountSyncUseCase(repository),
          ),
        ],
        child: ScreenUtilInit(
          designSize: const Size(390, 884),
          builder: (_, _) => MaterialApp(
            locale: const Locale('ar'),
            supportedLocales: const [Locale('ar')],
            localizationsDelegates: GlobalMaterialLocalizations.delegates,
            theme: AppTheme.light(),
            routes: {
              '/': (context) => Scaffold(
                body: TextButton(
                  onPressed: () => Navigator.pushNamed(context, '/account'),
                  child: const Text('فتح الحساب'),
                ),
              ),
              '/account': (_) => AccountPage(
                onOpenPrayer: (context) =>
                    Navigator.pushNamed(context, '/prayer'),
              ),
              '/prayer': (_) => const Scaffold(body: Text('صفحة الصلاة')),
            },
          ),
        ),
      ),
    );
    Future<void> tap(String text) async {
      await tester.tap(find.text(text));
      await tester.pumpAndSettle();
    }

    await tap('فتح الحساب');
    expect(find.text('أحمد محمود'), findsOneWidget);
    final email = tester.widget<Text>(find.text('ahmad@example.com'));
    expect(email.textDirection, TextDirection.ltr);
    await tap('مذكرة الصلاة');
    expect(find.text('صفحة الصلاة'), findsOneWidget);
    tester.state<NavigatorState>(find.byType(Navigator)).pop();
    await tester.pumpAndSettle();
    await tap('المساعدة');
    expect(find.text('قريباً'), findsOneWidget);

    await tap('تسجيل الخروج');
    expect(find.textContaining('لديك عمليات لم تتم مزامنتها'), findsOneWidget);
    await tap('إلغاء');
    expect(repository.retries, 1);
    expect(repository.signedOut, isFalse);
    expect(find.text('أحمد محمود'), findsOneWidget);

    await tap('تسجيل الخروج');
    await tap('نعم');
    expect(repository.signedOut, isTrue);
    expect(find.text('فتح الحساب'), findsOneWidget);
    expect(find.text('أحمد محمود'), findsNothing);
  });
}

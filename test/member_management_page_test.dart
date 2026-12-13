import 'package:collective_seal/core/errors/failure.dart';
import 'package:collective_seal/core/theme/app_theme.dart';
import 'package:collective_seal/features/khatma/domain/khatma.dart';
import 'package:collective_seal/features/member_management/domain/member_roster.dart';
import 'package:collective_seal/features/member_management/domain/member_roster_use_cases.dart';
import 'package:collective_seal/features/member_management/presentation/member_management_page.dart';
import 'package:collective_seal/features/member_management/presentation/member_roster_notifier.dart';
import 'package:dartz/dartz.dart' show Either, Left, Right;
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

class _Repository implements MemberRosterRepository {
  _Repository({this.uid = 'admin'});
  final String? uid;

  @override
  Stream<String?> watchSession() => Stream.value(uid);

  @override
  Future<Either<Failure, RosterConnection>> refresh(RosterKey key) async =>
      uid == 'admin'
      ? const Right(RosterConnection.online)
      : const Left(rosterAccessDenied);

  @override
  Stream<Either<Failure, MemberRosterSnapshot?>> watch(
    RosterKey key,
    String query,
  ) {
    const members = [
      RosterMember(
        uid: 'active',
        displayName: 'خالد العتيبي',
        role: 'member',
        standby: false,
        completedReadings: 19,
        slot: 10,
      ),
      RosterMember(
        uid: 'waiting',
        displayName: 'سعد القحطاني',
        role: 'member',
        standby: true,
        completedReadings: 0,
      ),
    ];
    return Stream.value(
      Right(
        MemberRosterSnapshot(
          type: KhatmaType.daily,
          startDate: DateTime.now(),
          cyclesPassed: 20,
          activeCount: 1,
          waitlistCount: 1,
          members: members
              .where((member) => member.displayName.contains(query))
              .toList(),
        ),
      ),
    );
  }
}

Future<void> _open(WidgetTester tester, _Repository repository) async {
  tester.view.physicalSize = const Size(390, 884);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        watchRosterSessionUseCaseProvider.overrideWithValue(
          WatchRosterSessionUseCase(repository),
        ),
        watchMemberRosterUseCaseProvider.overrideWithValue(
          WatchMemberRosterUseCase(repository),
        ),
        refreshMemberRosterUseCaseProvider.overrideWithValue(
          RefreshMemberRosterUseCase(repository),
        ),
      ],
      child: ScreenUtilInit(
        designSize: const Size(390, 884),
        builder: (_, _) => MaterialApp(
          locale: const Locale('ar'),
          supportedLocales: const [Locale('ar')],
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          theme: AppTheme.light(),
          home: const MemberManagementPage(khatmaId: 'group'),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets(
    'roster actions are placeholders and search reaches the waitlist',
    (tester) async {
      await _open(tester, _Repository());
      expect(find.text('خالد العتيبي'), findsOneWidget);
      expect(find.text('سعد القحطاني'), findsOneWidget);
      expect(find.textContaining('٩٥٪'), findsOneWidget);
      expect(
        tester.getTopLeft(find.text('خالد العتيبي')).dy,
        lessThan(tester.getTopLeft(find.text('سعد القحطاني')).dy),
      );

      await tester.tap(find.byTooltip('خيارات العضو'));
      await tester.pumpAndSettle();
      expect(find.text('تحويل لقائمة الانتظار'), findsOneWidget);
      await tester.tap(find.text('إزالة من الختمة'));
      await tester.pumpAndSettle();
      expect(find.text('قريباً'), findsOneWidget);
      expect(find.text('خالد العتيبي'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'سعد');
      await tester.pumpAndSettle();
      expect(find.text('خالد العتيبي'), findsNothing);
      await tester.tap(find.text('إضافة'));
      await tester.pumpAndSettle();
      expect(find.text('قريباً'), findsOneWidget);
      expect(find.text('سعد القحطاني'), findsOneWidget);
    },
  );

  testWidgets('a direct route denies non-admin users', (tester) async {
    await _open(tester, _Repository(uid: 'member'));
    expect(find.text(rosterAccessDenied.message), findsOneWidget);
    expect(find.byType(TextField), findsNothing);
    expect(find.byTooltip('خيارات العضو'), findsNothing);
  });
}

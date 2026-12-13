import 'package:collective_seal/core/theme/app_theme.dart';
import 'package:collective_seal/features/home/domain/home_state.dart';
import 'package:collective_seal/features/khatma/domain/khatma.dart';
import 'package:collective_seal/features/wird/domain/help_requests.dart';
import 'package:collective_seal/features/wird/presentation/wird_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('renders the assignment and handles offline reading actions', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 884);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final card = HomeKhatma(
      khatma: Khatma(
        id: 'group',
        name: 'ختمة',
        type: KhatmaType.daily,
        gender: KhatmaGender.female,
        adminId: 'reader',
        startDate: DateTime(2026, 12, 3),
        joinCode: 'CODE',
        sync: KhatmaSync.synced,
      ),
      cycle: HomeCycle(1, DateTime(2026, 12, 4, 20), const Duration(hours: 1)),
      slot: 11,
      memberUid: 'reader',
      completedSlots: 0,
      isDone: false,
      pendingSync: false,
    );
    var pending = false;
    var marked = false;
    var note = '';
    var offline = true;
    var status = HelpStatus.open;
    var fulfilled = false;
    late StateSetter update;
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(390, 884),
        builder: (_, _) => MaterialApp(
          locale: const Locale('ar'),
          supportedLocales: const [Locale('ar')],
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          theme: AppTheme.light(),
          home: Scaffold(
            body: StatefulBuilder(
              builder: (_, setState) {
                update = setState;
                return WirdContent(
                  assignment: card,
                  journal: (note: '', helpPending: pending),
                  offline: offline,
                  onNote: (value) async {
                    note = value;
                    return null;
                  },
                  onRead: () async {
                    marked = true;
                    return null;
                  },
                  onHelp: () async {
                    setState(() => pending = true);
                    return null;
                  },
                  helpFeed: (
                    ownStatus: HelpStatus.open,
                    entries: [
                      (
                        request: (
                          assignmentId: 'c1_s9',
                          cycle: 1,
                          juz: 10,
                          requesterId: 'peer',
                          status: status,
                          claimerId: status == HelpStatus.claimed
                              ? 'reader'
                              : null,
                        ),
                        requesterName: 'ريم',
                      ),
                    ],
                  ),
                  onClaimHelp: (_) async {
                    update(() => status = HelpStatus.claimed);
                    return null;
                  },
                  onFulfillHelp: (_) async {
                    fulfilled = true;
                    return null;
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('١٢'), findsOneWidget);
    expect(find.textContaining('الجمعة'), findsOneWidget);
    expect(find.textContaining('أنت غير متصل'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField), 'ملاحظتي');
    expect(note, 'ملاحظتي');
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pumpAndSettle();
    await tester.tap(find.text('تم القراءة'));
    await tester.pumpAndSettle();
    expect(marked, isTrue);
    await tester.tap(find.text('اقرأ عني'));
    await tester.pumpAndSettle();
    expect(find.text('طلب المساعدة في انتظار المزامنة'), findsOneWidget);
    expect(find.text('طلبات المساعدة المفتوحة'), findsNothing);
    expect(find.text('ريم'), findsNothing);
    expect(
      tester.widget<OutlinedButton>(find.byType(OutlinedButton)).onPressed,
      isNull,
    );
    update(() {
      offline = false;
      pending = false;
    });
    await tester.pumpAndSettle();
    expect(find.text('طلبك مفتوح - بانتظار مساعدة'), findsOneWidget);
    expect(find.text('طلبات المساعدة المفتوحة'), findsOneWidget);
    expect(find.text('ريم'), findsOneWidget);
    final claim = find.text('أنا سأقرأها عنك');
    await tester.ensureVisible(claim);
    await tester.tap(claim);
    await tester.pumpAndSettle();
    final fulfill = find.text('تمت القراءة بالنيابة');
    await tester.ensureVisible(fulfill);
    await tester.tap(fulfill);
    await tester.pumpAndSettle();
    expect(fulfilled, isTrue);
    expect(tester.takeException(), isNull);
  });
}

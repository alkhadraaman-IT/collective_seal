import 'package:collective_seal/core/errors/failure.dart';
import 'package:collective_seal/features/khatma/domain/khatma.dart';
import 'package:collective_seal/features/khatma/domain/khatma_repository.dart';
import 'package:collective_seal/features/khatma/domain/khatma_use_cases.dart';
import 'package:collective_seal/features/khatma/presentation/create_khatma_notifier.dart';
import 'package:collective_seal/main.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('creation form is RTL and displays a fixed capacity', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 884);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const ProviderScope(child: MyApp()));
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

  testWidgets('a saved draft is shown immediately while waiting to sync', (
    tester,
  ) async {
    final repository = _OfflineRepository();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          createKhatmaUseCaseProvider.overrideWithValue(
            CreateKhatmaUseCase(repository),
          ),
          watchKhatmaUseCaseProvider.overrideWithValue(
            WatchKhatmaUseCase(repository),
          ),
        ],
        child: const MyApp(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('إنشاء ختمة'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'ختمة الأصدقاء');
    final submit = find.widgetWithText(FilledButton, 'إنشاء الختمة');
    await tester.ensureVisible(submit);
    await tester.pumpAndSettle();
    await tester.tap(submit);
    await tester.pumpAndSettle();

    expect(find.textContaining('تم حفظ الختمة على هذا الجهاز'), findsOneWidget);
    expect(repository.saved.name, 'ختمة الأصدقاء');
  });
}

class _OfflineRepository implements KhatmaRepository {
  late Khatma saved;

  @override
  Future<Either<Failure, Khatma>> create(KhatmaDraft draft) async {
    saved = Khatma(
      id: 'offline',
      name: draft.name,
      type: draft.type,
      gender: draft.gender,
      adminId: 'creator',
      startDate: draft.startDate,
      joinCode: 'CODE',
      sync: KhatmaSync.pending,
    );
    return right(saved);
  }

  @override
  Stream<Either<Failure, Khatma>> watch(String id) =>
      Stream.value(right(saved));
}

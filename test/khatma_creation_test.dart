import 'package:collective_seal/core/auth/session_coordinator.dart';
import 'package:collective_seal/core/theme/app_theme.dart';
import 'package:collective_seal/features/khatma/data/khatma_database.dart';
import 'package:collective_seal/features/khatma/data/khatma_local_data_source.dart';
import 'package:collective_seal/features/khatma/data/khatma_model.dart';
import 'package:collective_seal/features/khatma/data/khatma_remote_data_source.dart';
import 'package:collective_seal/features/khatma/data/khatma_repository_impl.dart';
import 'package:collective_seal/features/khatma/domain/khatma.dart';
import 'package:collective_seal/features/khatma/domain/khatma_use_cases.dart';
import 'package:collective_seal/features/khatma/presentation/create_khatma_notifier.dart';
import 'package:collective_seal/features/khatma/presentation/create_khatma_page.dart';
import 'package:collective_seal/features/prayer_reminder/domain/prayer_settings.dart';
import 'package:collective_seal/features/prayer_reminder/presentation/prayer_providers.dart';
import 'package:drift/native.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/data/latest_all.dart' as tz;

class _Remote implements KhatmaRemoteDataSource {
  bool online = false;
  final documents = <String, (KhatmaModel, KhatmaMember)>{};

  @override
  String get uid => 'creator';

  @override
  Stream<String?> get accountChanges => Stream.value(uid);

  @override
  Future<KhatmaProfile> profile(String uid, {required bool cached}) async {
    throw StateError('The test already stored the creator profile in Drift.');
  }

  @override
  Future<void> create(
    KhatmaModel khatma,
    KhatmaMember creator, {
    required void Function() validateSession,
  }) async {
    validateSession();
    if (!online) {
      throw FirebaseException(plugin: 'cloud_firestore', code: 'unavailable');
    }
    documents[khatma.id] = (khatma, creator);
  }
}

void main() {
  late KhatmaDatabase db;
  late KhatmaLocalDataSource local;
  late _Remote remote;
  late KhatmaRepositoryImpl repository;
  late CreateKhatmaUseCase create;
  late SessionCoordinator sessions;

  KhatmaDraft draft({
    String name = '  ختمة الأصدقاء  ',
    KhatmaGender gender = KhatmaGender.female,
    DateTime? date,
  }) => KhatmaDraft(
    name: name,
    type: KhatmaType.weekly,
    gender: gender,
    startDate: date ?? DateTime(2026, 12, 4),
    city: const PrayerPlace(
      'دمشق',
      33.5138,
      36.2765,
      'Asia/Damascus',
      PrayerCalculationMethod.jordan,
    ),
  );

  setUpAll(tz.initializeTimeZones);

  setUp(() async {
    db = KhatmaDatabase(NativeDatabase.memory());
    local = KhatmaLocalDataSource(db);
    await local.cacheProfile(
      const KhatmaProfile(
        uid: 'creator',
        name: 'نور',
        gender: KhatmaGender.female,
      ),
    );
    remote = _Remote();
    sessions = SessionCoordinator(() => remote.uid, remote.accountChanges);
    repository = KhatmaRepositoryImpl(local, remote, sessions);
    create = CreateKhatmaUseCase(repository);
  });

  tearDown(() async {
    await repository.close();
    await sessions.close();
    await db.close();
  });

  test('saves before network sync and resumes the same operation', () async {
    final result = await create(draft());
    final saved = result.fold((failure) => throw failure, (value) => value);
    expect(saved.sync, KhatmaSync.pending);
    expect(saved.name, 'ختمة الأصدقاء');
    final schedule = saved.schedule!;
    expect(saved.startDate, schedule.firstStartUtc);
    expect(schedule.firstStartUtc.hour, 14);
    expect(
      schedule.firstEndUtc,
      isNot(schedule.firstStartUtc.add(const Duration(days: 7))),
    );
    final row = await db.select(db.khatmasTable).getSingle();
    expect(KhatmaModel.fromDrift(row).schedule, schedule);
    final slot = await db.select(db.khatmaSlots).getSingle();
    final member = await db.select(db.khatmaMembers).getSingle();
    expect(row.maxMembers, 30);
    expect(slot.slot, 0);
    expect(slot.uid, 'creator');
    expect(member.uid, 'creator');
    expect(member.slot, 0);
    expect(member.role, 'admin');
    expect(remote.documents, isEmpty);

    await repository.close();
    repository = KhatmaRepositoryImpl(local, remote, sessions);
    final updates = local.watch(saved.id, 'creator');
    expect((await updates.first)!.sync, KhatmaSync.pending);
    remote.online = true;
    await repository.syncPending();
    expect((await updates.first)!.sync, KhatmaSync.synced);
    final document = remote.documents[saved.id]!.$1.toFirestore();
    expect(document['maxMembers'], 30);
    expect(KhatmaModel.fromFirestore(saved.id, document).schedule, schedule);
    final legacyDocument = {...document}..remove('schedule');
    expect(
      KhatmaModel.fromFirestore(saved.id, legacyDocument).schedule,
      isNull,
    );
    expect(remote.documents[saved.id]!.$2.role, 'admin');
  });

  test('rejects a gender mismatch and a blank name before writing', () async {
    expect((await create(draft(gender: KhatmaGender.male))).isLeft(), isTrue);
    expect((await create(draft(name: ' '))).isLeft(), isTrue);
    expect(await db.select(db.khatmasTable).get(), isEmpty);
    expect(await db.select(db.khatmaSlots).get(), isEmpty);
  });

  test('rejects a non-Friday weekly start before writing', () async {
    expect((await create(draft(date: DateTime(2026, 12, 5)))).isLeft(), isTrue);
    expect(await db.select(db.khatmasTable).get(), isEmpty);
  });

  testWidgets('the weekly calendar only enables Fridays', (tester) async {
    tester.view.physicalSize = const Size(390, 884);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          prayerSettingsProvider.overrideWith(
            (ref) => Stream.value(PrayerSettings(place: draft().city)),
          ),
        ],
        child: ScreenUtilInit(
          designSize: const Size(390, 884),
          builder: (_, _) => MaterialApp(
            locale: const Locale('ar'),
            supportedLocales: const [Locale('ar')],
            localizationsDelegates: GlobalMaterialLocalizations.delegates,
            theme: AppTheme.light(),
            home: const CreateKhatmaPage(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('دمشق'), findsOneWidget);
    final dateField = find.byWidgetPredicate(
      (widget) =>
          widget is Semantics && widget.properties.label == 'تاريخ البدء',
    );
    await tester.ensureVisible(dateField);
    await tester.tap(dateField);
    await tester.pumpAndSettle();

    final dialog = tester.widget<DatePickerDialog>(
      find.byType(DatePickerDialog),
    );
    expect(dialog.initialDate!.weekday, DateTime.friday);
    expect(dialog.selectableDayPredicate!(DateTime(2026, 12, 4)), isTrue);
    expect(dialog.selectableDayPredicate!(DateTime(2026, 12, 5)), isFalse);
  });

  test('notifier emits a local success while remote sync is offline', () async {
    final container = ProviderContainer(
      overrides: [
        createKhatmaUseCaseProvider.overrideWithValue(create),
        watchKhatmaUseCaseProvider.overrideWithValue(
          WatchKhatmaUseCase(repository),
        ),
      ],
    );
    addTearDown(container.dispose);
    final states = <AsyncValue<Khatma?>>[];
    final listener = container.listen(
      createKhatmaProvider,
      (_, next) => states.add(next),
    );
    addTearDown(listener.close);
    await container.read(createKhatmaProvider.future);
    final notifier = container.read(createKhatmaProvider.notifier);
    await notifier.submit(draft());
    final value = container.read(createKhatmaProvider).requireValue!;
    expect(states.any((state) => state.isLoading), isTrue);
    expect(value.sync, KhatmaSync.pending);
    await notifier.submit(draft());
    expect(await db.select(db.khatmasTable).get(), hasLength(1));
    final saved = container.listen(
      savedKhatmaProvider(value.id).future,
      (_, _) {},
    );
    addTearDown(saved.close);
    expect((await saved.read()).sync, KhatmaSync.pending);
  });
}

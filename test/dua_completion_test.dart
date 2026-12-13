import 'dart:io';

import 'package:collective_seal/core/theme/app_theme.dart';
import 'package:collective_seal/features/dua/data/dua_acknowledgements.dart';
import 'package:collective_seal/features/dua/domain/dua_prompt.dart';
import 'package:collective_seal/features/dua/presentation/dua_presenter.dart';
import 'package:collective_seal/features/home/data/home_local_snapshot.dart';
import 'package:collective_seal/features/home/domain/home_state.dart';
import 'package:collective_seal/features/home/presentation/home_notifier.dart';
import 'package:collective_seal/features/khatma/data/khatma_database.dart';
import 'package:collective_seal/features/khatma/data/khatma_model.dart';
import 'package:collective_seal/features/khatma/domain/khatma.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _CompletedHome extends Home {
  @override
  Stream<HomeState> build() {
    final now = DateTime.utc(2026, 12, 4, 12);
    final khatma = KhatmaModel(
      id: 'group',
      name: 'ختمة',
      type: KhatmaType.weekly,
      gender: KhatmaGender.female,
      adminId: 'reader',
      startDate: now,
      joinCode: 'code',
      sync: KhatmaSync.synced,
    );
    return Stream.value(
      HomeState(
        khatmas: [
          HomeKhatma(
            khatma: khatma,
            cycle: HomeCycle.at(khatma, now),
            slot: 29,
            memberUid: 'reader',
            completedSlots: 30,
            isDone: true,
            pendingSync: false,
            duaTriggers: const {DuaTrigger.personal, DuaTrigger.group},
          ),
        ],
      ),
    );
  }
}

class _Acknowledgements implements DuaAcknowledgementStore {
  final saved = <DuaPrompt>[];

  @override
  Future<Set<DuaTrigger>> acknowledged(DuaCycle key) async => {
    for (final prompt in saved)
      if (prompt.key == key) ...prompt.triggers,
  };

  @override
  Future<void> acknowledge(DuaPrompt prompt) async => saved.add(prompt);
}

void main() {
  testWidgets('a combined prompt opens once and closing acknowledges both', (
    tester,
  ) async {
    final store = _Acknowledgements();
    final container = ProviderContainer(
      overrides: [
        homeProvider.overrideWith(_CompletedHome.new),
        duaAcknowledgementStoreProvider.overrideWithValue(store),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: AppTheme.light(),
          home: const DuaPresenter(child: Scaffold()),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('دعاء ختم القرآن'), findsOneWidget);
    expect(find.byType(SingleChildScrollView), findsOneWidget);
    expect(store.saved, isEmpty);
    await tester.tap(find.text('إغلاق'));
    await tester.pumpAndSettle();
    expect(store.saved.single.triggers, {
      DuaTrigger.personal,
      DuaTrigger.group,
    });
    container.invalidate(homeProvider);
    await tester.pumpAndSettle();
    expect(find.text('دعاء ختم القرآن'), findsNothing);
  });

  test(
    'only confirmed distinct Juz qualify, including a volunteer Juz 30',
    () async {
      final db = KhatmaDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final now = DateTime.utc(2026, 12, 4, 12);
      final khatma = KhatmaModel(
        id: 'group',
        name: 'ختمة',
        type: KhatmaType.weekly,
        gender: KhatmaGender.female,
        adminId: 'reader',
        startDate: now,
        joinCode: 'code',
        sync: KhatmaSync.synced,
      );
      await db.into(db.khatmasTable).insert(khatma.toDrift());
      await db
          .into(db.khatmaMembers)
          .insert(
            const KhatmaMember(
              khatmaId: 'group',
              uid: 'reader',
              slot: 0,
              displayName: 'نور',
              role: 'admin',
              standby: false,
            ),
          );

      HomeReading reading(int juz, {bool pending = false, String? error}) =>
          HomeReading(
            khatmaId: 'group',
            assignmentId: 'c1_s${juz - 1}',
            cycle: 1,
            uid: juz == 30 ? null : 'peer',
            readerUid: juz == 30 ? 'reader' : null,
            slot: juz - 1,
            juz: juz,
            doneAt: now,
            pendingSync: pending,
            syncError: error,
          );

      await db.batch((batch) {
        batch.insertAll(db.homeReadings, [
          for (var juz = 1; juz < 30; juz++) reading(juz),
          reading(29).copyWith(assignmentId: '1_legacy'),
          reading(30, pending: true),
          reading(30).copyWith(assignmentId: 'c2_s29', cycle: 2),
        ]);
      });

      Future<Set<DuaTrigger>> triggers() async => (await HomeLocalSnapshot(
        db,
      ).snapshot('reader', now)).khatmas.single.duaTriggers;

      expect(await triggers(), isEmpty);
      await db
          .into(db.homeReadings)
          .insertOnConflictUpdate(reading(30, error: 'rejected'));
      expect(await triggers(), isEmpty);
      await db
          .into(db.homeReadings)
          .insertOnConflictUpdate(reading(30).toCompanion(false));
      expect(await triggers(), {DuaTrigger.personal, DuaTrigger.group});
    },
  );

  test(
    'acknowledgements survive reopening and are scoped by trigger and cycle',
    () async {
      final directory = await Directory.systemTemp.createTemp('dua_');
      addTearDown(() => directory.delete(recursive: true));
      final file = File('${directory.path}/khatma.sqlite');
      const key = (uid: 'reader', khatmaId: 'group', cycle: 1);
      final db = KhatmaDatabase(NativeDatabase(file));
      try {
        final store = DuaAcknowledgementStore(db);
        await store.acknowledge((key: key, triggers: {DuaTrigger.personal}));
        expect(await store.acknowledged(key), {DuaTrigger.personal});
        await store.acknowledge((
          key: key,
          triggers: {DuaTrigger.personal, DuaTrigger.group},
        ));
      } finally {
        await db.close();
      }

      final reopened = KhatmaDatabase(NativeDatabase(file));
      addTearDown(reopened.close);
      final store = DuaAcknowledgementStore(reopened);
      expect(await store.acknowledged(key), {
        DuaTrigger.personal,
        DuaTrigger.group,
      });
      expect(
        await store.acknowledged((uid: 'reader', khatmaId: 'group', cycle: 2)),
        isEmpty,
      );
      expect(
        await store.acknowledged((uid: 'peer', khatmaId: 'group', cycle: 1)),
        isEmpty,
      );
    },
  );
}

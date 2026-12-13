import 'dart:async';

import 'package:collective_seal/core/auth/session_coordinator.dart';
import 'package:collective_seal/features/home/data/home_local_data_source.dart';
import 'package:collective_seal/features/home/data/home_remote_data_source.dart';
import 'package:collective_seal/features/home/data/home_repository_impl.dart';
import 'package:collective_seal/features/home/domain/home_state.dart';
import 'package:collective_seal/features/home/domain/home_use_cases.dart';
import 'package:collective_seal/features/home/presentation/home_notifier.dart';
import 'package:collective_seal/features/khatma/data/khatma_database.dart';
import 'package:collective_seal/features/khatma/data/khatma_model.dart';
import 'package:collective_seal/features/khatma/domain/khatma.dart';
import 'package:collective_seal/features/khatma/domain/khatma_schedule.dart';
import 'package:collective_seal/features/prayer_reminder/domain/prayer_settings.dart';
import 'package:drift/native.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/data/latest_all.dart' as tz;

class _Remote implements HomeRemoteDataSource {
  _Remote(this.group, this.member);

  final KhatmaModel group;
  final KhatmaMember member;
  bool online = false;
  final synced = <int, HomeReading>{};

  @override
  String get uid => member.uid;

  @override
  Stream<String?> get accountChanges => Stream.value(uid);

  void _requireOnline() {
    if (!online) {
      throw FirebaseException(plugin: 'cloud_firestore', code: 'unavailable');
    }
  }

  @override
  Future<HomeRemoteSnapshot> fetch(SessionToken session, DateTime now) async {
    _requireOnline();
    return HomeRemoteSnapshot([
      (
        khatma: group,
        member: member,
        cycle: 2,
        readings: synced.values.toList(),
      ),
    ]);
  }

  @override
  Future<void> syncReading(SessionToken session, HomeReading reading) async {
    _requireOnline();
    synced.putIfAbsent(reading.cycle, () => reading);
  }
}

Future<HomeState> _when(
  ProviderContainer provider,
  bool Function(HomeState) predicate,
) async {
  final result = Completer<HomeState>();
  final listener = provider.listen(homeProvider, (_, next) {
    final state = next.value;
    if (!result.isCompleted && state != null && predicate(state)) {
      result.complete(state);
    }
  }, fireImmediately: true);
  try {
    return await result.future.timeout(const Duration(seconds: 5));
  } finally {
    listener.close();
  }
}

void main() {
  test(
    'notifier queues once offline, updates progress and syncs after reopening',
    () async {
      tz.initializeTimeZones();
      final schedule = KhatmaSchedule.forDate(
        const PrayerPlace('دمشق', 33.51, 36.29, 'Asia/Damascus'),
        DateTime.utc(2026, 12, 4),
        KhatmaType.weekly,
      );
      final now = schedule.firstEndUtc.add(const Duration(hours: 1));
      final group = KhatmaModel(
        id: 'group',
        name: 'ختمة الأصدقاء',
        type: KhatmaType.weekly,
        gender: KhatmaGender.female,
        adminId: 'member',
        startDate: schedule.firstStartUtc,
        schedule: schedule,
        joinCode: 'code',
        sync: KhatmaSync.synced,
      );
      const member = KhatmaMember(
        khatmaId: 'group',
        uid: 'member',
        slot: 29,
        displayName: 'نور',
        role: 'member',
        standby: false,
      );
      final db = KhatmaDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      await db.into(db.khatmasTable).insert(group.toDrift());
      await db.into(db.khatmaMembers).insert(member);
      await db
          .into(db.homeReadings)
          .insert(
            HomeReading(
              khatmaId: 'group',
              assignmentId: 'c2_s2',
              cycle: 2,
              uid: 'peer',
              slot: 2,
              juz: 4,
              doneAt: schedule.firstEndUtc,
              pendingSync: false,
            ),
          );

      final remote = _Remote(group, member);
      final sessions = SessionCoordinator(
        () => remote.uid,
        remote.accountChanges,
      );
      addTearDown(sessions.close);
      final repository = HomeRepositoryImpl(
        HomeLocalDataSource(db),
        remote,
        sessions,
        clock: () => now,
      );
      final provider = ProviderContainer(
        overrides: [
          watchHomeUseCaseProvider.overrideWithValue(
            WatchHomeUseCase(repository),
          ),
          markReadingUseCaseProvider.overrideWithValue(
            MarkReadingUseCase(repository),
          ),
        ],
      );
      addTearDown(provider.dispose);
      final subscription = provider.listen(homeProvider, (_, _) {});
      addTearDown(subscription.close);

      final initial = await _when(provider, (state) => state.isOffline);
      final card = initial.khatmas.single;
      expect(card.displayedJuz, 1);
      expect(card.completedSlots, 1);
      final notifier = provider.read(homeProvider.notifier);
      expect(
        await Future.wait([notifier.markRead(card), notifier.markRead(card)]),
        [null, null],
      );
      final saved = (await _when(
        provider,
        (state) => state.khatmas.single.pendingSync,
      )).khatmas.single;
      expect(saved.isDone, isTrue);
      expect(saved.displayedJuz, 2);
      expect(saved.completedSlots, 2);
      final readings = await db.select(db.homeReadings).get();
      expect(readings.where((reading) => reading.pendingSync).single.juz, 1);
      expect(readings.length, 2);
      expect(remote.synced, isEmpty);

      remote.online = true;
      provider.invalidate(homeProvider);
      final synced = (await _when(
        provider,
        (state) =>
            !state.isOffline &&
            state.khatmas.isNotEmpty &&
            state.khatmas.single.isDone &&
            !state.khatmas.single.pendingSync,
      )).khatmas.single;
      expect(synced.isDone, isTrue);
      expect(remote.synced[2]!.uid, member.uid);
      expect(remote.synced[2]!.assignmentId, 'c2_s29');
      expect(
        (await db.select(db.homeReadings).get()).any((row) => row.pendingSync),
        isFalse,
      );
    },
  );
}

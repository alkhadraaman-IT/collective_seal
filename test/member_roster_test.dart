import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collective_seal/features/account/data/account_local_data_source.dart';
import 'package:collective_seal/features/khatma/data/khatma_database.dart';
import 'package:collective_seal/features/khatma/domain/khatma.dart';
import 'package:collective_seal/features/member_management/data/member_roster_local_data_source.dart';
import 'package:collective_seal/features/member_management/data/member_roster_remote_data_source.dart';
import 'package:collective_seal/features/member_management/data/member_roster_repository_impl.dart';
import 'package:collective_seal/features/member_management/data/roster_member_model.dart';
import 'package:collective_seal/features/member_management/domain/member_roster.dart';
import 'package:collective_seal/features/member_management/domain/member_roster_use_cases.dart';
import 'package:collective_seal/features/member_management/presentation/member_roster_notifier.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

const _key = (khatmaId: 'group', adminId: 'admin');

class _Remote implements MemberRosterRemoteDataSource {
  @override
  String? uid = _key.adminId;
  Exception? error;
  int calls = 0;

  @override
  Stream<String?> get accountChanges => Stream.value(uid);

  @override
  Future<MemberRosterSnapshot> fetch(RosterKey key, DateTime now) async {
    calls++;
    if (error case final failure?) throw failure;
    return MemberRosterSnapshot(
      type: KhatmaType.daily,
      startDate: DateTime.utc(2024, 1, 1),
      cyclesPassed: 4,
      activeCount: 1,
      waitlistCount: 1,
      members: [
        RosterMemberModel.fromFirestore('active_id', {
          'displayName': 'خالد العتيبي',
          'slot': 29,
        }, 3),
        RosterMemberModel.fromFirestore('waiting_id', {
          'displayName': 'سعد القحطاني%',
          'standby': true,
          'joinedAt': Timestamp.fromDate(now.subtract(const Duration(days: 2))),
        }, 0),
      ],
    );
  }
}

void main() {
  late KhatmaDatabase db;
  late _Remote remote;
  late MemberRosterRepositoryImpl repository;
  final now = DateTime.utc(2024, 1, 5);

  setUp(() {
    db = KhatmaDatabase(NativeDatabase.memory());
    remote = _Remote();
    repository = MemberRosterRepositoryImpl(
      MemberRosterLocalDataSource(db),
      remote,
      now: () => now,
    );
  });
  tearDown(() => db.close());

  test(
    'refresh caches the roster and Drift searches Arabic names literally',
    () async {
      final refresh = RefreshMemberRosterUseCase(repository);
      final watch = WatchMemberRosterUseCase(repository);
      expect(await WatchRosterSessionUseCase(repository)().first, _key.adminId);
      expect((await watch(_key, '').first).getOrElse(() => null), isNull);
      expect(
        (await refresh(_key)).getOrElse(() => throw StateError('refresh')),
        RosterConnection.online,
      );

      final roster = (await watch(_key, '').first).getOrElse(() => null)!;
      expect(roster.members.map((member) => member.uid), [
        'active_id',
        'waiting_id',
      ]);
      expect(roster.members.first.adherence(roster.cyclesPassed), 75);
      expect(roster.members.first.adherence(0), isNull);
      expect(roster.members.last.slot, isNull);
      expect(roster.members.last.waitDays(now), 2);

      final filtered = (await watch(
        _key,
        '  خالد ',
      ).first).getOrElse(() => null)!;
      expect(filtered.members.single.uid, 'active_id');
      expect(filtered.waitlistCount, 1);
      expect(
        (await watch(
          _key,
          '%',
        ).first).getOrElse(() => null)!.members.single.uid,
        'waiting_id',
      );
      expect(
        (await watch(_key, 'غير موجود').first).getOrElse(() => null)!.members,
        isEmpty,
      );
      expect(remote.calls, 1);
    },
  );

  test('offline reads reuse the cache and rejected access clears it', () async {
    final refresh = RefreshMemberRosterUseCase(repository);
    final watch = WatchMemberRosterUseCase(repository);
    expect((await refresh(_key)).isRight(), isTrue);
    remote.error = FirebaseException(
      plugin: 'cloud_firestore',
      code: 'unavailable',
    );
    expect(
      (await refresh(_key)).getOrElse(() => throw StateError('offline')),
      RosterConnection.offline,
    );
    expect(
      (await watch(_key, '').first).getOrElse(() => null)!.members,
      hasLength(2),
    );

    remote.uid = 'other';
    expect((await watch(_key, '').first).isLeft(), isTrue);
    expect((await refresh(_key)).isLeft(), isTrue);
    expect(remote.calls, 2);

    remote.uid = _key.adminId;
    remote.error = FirebaseException(
      plugin: 'cloud_firestore',
      code: 'permission-denied',
    );
    expect(
      (await refresh(_key)).fold((error) => error, (_) => null),
      rosterAccessDenied,
    );
    expect((await watch(_key, '').first).getOrElse(() => null), isNull);
    expect(await db.select(db.memberRosterEntries).get(), isEmpty);
  });

  test('sign-out cleanup removes the admin roster cache', () async {
    expect(
      (await RefreshMemberRosterUseCase(repository)(_key)).isRight(),
      isTrue,
    );
    await db.transaction(() => AccountLocalDataSource(db).clear(_key.adminId));
    expect(await db.select(db.memberRosterHeaders).get(), isEmpty);
    expect(await db.select(db.memberRosterEntries).get(), isEmpty);
  });

  test(
    'notifier reacts to local search without refreshing Firestore',
    () async {
      await RefreshMemberRosterUseCase(repository)(_key);
      final container = ProviderContainer.test(
        overrides: [
          watchMemberRosterUseCaseProvider.overrideWithValue(
            WatchMemberRosterUseCase(repository),
          ),
        ],
      );
      final provider = memberRosterProvider(_key);
      final listener = container.listen(provider, (_, _) {});
      expect((await container.read(provider.future))!.members, hasLength(2));
      container.read(memberSearchProvider(_key).notifier).update('سعد');
      // Reading the provider flushes the search-triggered rebuild.
      container.read(provider);
      expect(
        (await container.read(provider.future))!.members.single.uid,
        'waiting_id',
      );
      expect(remote.calls, 1);
      listener.close();
    },
  );
}

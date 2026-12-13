import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collective_seal/core/auth/session_coordinator.dart';
import 'package:collective_seal/features/khatma/data/khatma_database.dart';
import 'package:collective_seal/features/khatma/domain/khatma.dart';
import 'package:collective_seal/features/wird/data/drift_wird_repository.dart';
import 'package:collective_seal/features/wird/data/firestore_help_requests.dart';
import 'package:collective_seal/features/wird/data/help_requests_repository.dart';
import 'package:collective_seal/features/wird/domain/help_requests.dart';
import 'package:collective_seal/features/wird/domain/wird_use_cases.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const key = (khatmaId: 'group', cycle: 2, uid: 'reader');
  late KhatmaDatabase db;
  late SessionCoordinator sessions;
  late FirestoreDriftHelpRequestsRepository repository;
  late DriftWirdRepository journal;
  late _Remote remote;

  setUp(() {
    db = KhatmaDatabase(NativeDatabase.memory());
    sessions = SessionCoordinator(() => key.uid, const Stream.empty());
    journal = DriftWirdRepository(db, () => key.uid, sessions: sessions);
    remote = _Remote();
    repository = FirestoreDriftHelpRequestsRepository(
      db,
      journal,
      sessions,
      remote,
    );
  });
  tearDown(() async {
    await sessions.close();
    await db.close();
  });

  test(
    'online help uses the current assignment and bypasses the queue',
    () async {
      expect(
        (await WirdHelpUseCases(repository).request(key, 12, false)).isRight(),
        isTrue,
      );
      expect(remote.creates, [(key, 12)]);
      expect(await db.select(db.wirdJournals).get(), isEmpty);
    },
  );

  test(
    'a connection loss queues help and retry preserves the local note',
    () async {
      await db
          .into(db.khatmasTable)
          .insert(
            KhatmasTableCompanion.insert(
              id: key.khatmaId,
              name: 'ختمة',
              type: KhatmaType.daily,
              gender: KhatmaGender.female,
              adminId: key.uid,
              startDate: DateTime.utc(2026, 12, 1),
              joinCode: 'CODE',
              maxMembers: 30,
              sync: KhatmaSync.synced,
            ),
          );
      await db
          .into(db.khatmaMembers)
          .insert(
            KhatmaMember(
              khatmaId: key.khatmaId,
              uid: key.uid,
              slot: 10,
              displayName: 'ريم',
              role: 'admin',
              standby: false,
            ),
          );
      await journal.saveNote(key, 'ملاحظتي');
      remote.offline = true;
      final help = WirdHelpUseCases(repository);
      expect((await help.request(key, 12, false)).isRight(), isTrue);
      expect((await help.request(key, 12, true)).isRight(), isTrue);
      expect(remote.creates, [(key, 12)]);
      final session = sessions.capture(key.uid, 'test help retry')!;
      await repository.flush(session);
      expect(
        (await db.select(db.wirdJournals).getSingle()).pendingSync,
        isTrue,
      );

      remote.offline = false;
      await repository.flush(session);
      final row = await db.select(db.wirdJournals).getSingle();
      expect(remote.creates, [(key, 12), (key, 12), (key, 12)]);
      expect(row.pendingSync, isFalse);
      expect(row.note, 'ملاحظتي');
    },
  );
}

class _Remote implements HelpRequestsRemoteDataSource {
  final creates = <(WirdKey, int)>[];
  bool offline = false;

  @override
  Future<void> create(WirdKey key, int juz, SessionToken session) async {
    creates.add((key, juz));
    if (offline) {
      throw FirebaseException(plugin: 'cloud_firestore', code: 'unavailable');
    }
  }

  @override
  Stream<HelpFeed?> watch(WirdKey key, SessionToken session) =>
      const Stream.empty();

  @override
  Future<void> claim(WirdKey key, HelpRequest request, SessionToken session) =>
      throw UnimplementedError();

  @override
  Future<void> fulfill(
    WirdKey key,
    HelpRequest request,
    SessionToken session,
  ) => throw UnimplementedError();
}

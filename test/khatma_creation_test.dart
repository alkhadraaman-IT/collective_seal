import 'package:collective_seal/features/khatma/data/khatma_database.dart';
import 'package:collective_seal/features/khatma/data/khatma_local_data_source.dart';
import 'package:collective_seal/features/khatma/data/khatma_model.dart';
import 'package:collective_seal/features/khatma/data/khatma_remote_data_source.dart';
import 'package:collective_seal/features/khatma/data/khatma_repository_impl.dart';
import 'package:collective_seal/features/khatma/domain/khatma.dart';
import 'package:collective_seal/features/khatma/domain/khatma_use_cases.dart';
import 'package:collective_seal/features/khatma/presentation/create_khatma_notifier.dart';
import 'package:drift/native.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _Remote implements KhatmaRemoteDataSource {
  bool online = false;
  bool permitted = true;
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
  Future<void> create(KhatmaModel khatma, KhatmaMember creator) async {
    if (!online) {
      throw FirebaseException(plugin: 'cloud_firestore', code: 'unavailable');
    }
    if (!permitted) {
      throw FirebaseException(
        plugin: 'cloud_firestore',
        code: 'permission-denied',
      );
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

  KhatmaDraft draft({
    String name = '  ختمة الأصدقاء  ',
    KhatmaGender gender = KhatmaGender.female,
  }) => KhatmaDraft(
    name: name,
    type: KhatmaType.weekly,
    gender: gender,
    startDate: DateTime(2026, 12, 4),
  );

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
    repository = KhatmaRepositoryImpl(local, remote);
    create = CreateKhatmaUseCase(repository);
  });

  tearDown(() async {
    await repository.close();
    await db.close();
  });

  test('saves before network sync and resumes the same operation', () async {
    final result = await create(draft());
    final saved = result.fold((failure) => throw failure, (value) => value);
    expect(saved.sync, KhatmaSync.pending);
    expect(saved.name, 'ختمة الأصدقاء');
    expect(saved.startDate, DateTime.utc(2026, 12, 4));
    final row = await db.select(db.khatmasTable).getSingle();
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
    repository = KhatmaRepositoryImpl(local, remote);
    final updates = local.watch(saved.id, 'creator');
    expect((await updates.first)!.sync, KhatmaSync.pending);
    remote.online = true;
    await repository.syncPending();
    expect((await updates.first)!.sync, KhatmaSync.synced);
    expect(remote.documents[saved.id]!.$1.toFirestore()['maxMembers'], 30);
    expect(remote.documents[saved.id]!.$2.role, 'admin');
  });

  test('rejects a gender mismatch and a blank name before writing', () async {
    expect((await create(draft(gender: KhatmaGender.male))).isLeft(), isTrue);
    expect((await create(draft(name: ' '))).isLeft(), isTrue);
    expect(await db.select(db.khatmasTable).get(), isEmpty);
    expect(await db.select(db.khatmaSlots).get(), isEmpty);
  });

  test('a server rule rejection remains visible on the saved draft', () async {
    remote.online = true;
    remote.permitted = false;
    final result = await create(draft());
    final saved = result.fold((failure) => throw failure, (value) => value);
    await repository.syncPending();
    final latest = (await local.watch(saved.id, 'creator').first)!;
    expect(latest.sync, KhatmaSync.rejected);
    expect(latest.syncError, isNotEmpty);
    expect(await local.queued('creator'), isEmpty);
    expect(await db.select(db.khatmaSlots).get(), hasLength(1));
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
    final savedProvider = savedKhatmaProvider(value.id);
    final savedListener = container.listen(savedProvider, (_, _) {});
    addTearDown(savedListener.close);
    expect(
      (await container.read(savedProvider.future)).sync,
      KhatmaSync.pending,
    );
  });
}

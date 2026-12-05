import 'package:collective_seal/core/di/injection_container.dart';
import 'package:collective_seal/features/khatma/data/khatma_database.dart';
import 'package:collective_seal/features/wird/data/drift_wird_repository.dart';
import 'package:collective_seal/features/wird/domain/wird_use_cases.dart';
import 'package:collective_seal/features/wird/presentation/wird_notifier.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const key = (khatmaId: 'group', cycle: 2, uid: 'reader');
  late KhatmaDatabase db;
  late String uid;
  late DriftWirdRepository repository;

  setUp(() {
    db = KhatmaDatabase(NativeDatabase.memory());
    uid = key.uid;
    repository = DriftWirdRepository(db, () => uid);
  });
  tearDown(() => db.close());

  test('private note and pending help survive independent updates', () async {
    final save = SaveWirdNoteUseCase(repository);
    final queue = QueueWirdHelpUseCase(repository);
    expect((await save(key, 'مسودة')).isRight(), isTrue);
    expect((await queue(key, 12)).isRight(), isTrue);
    expect((await queue(key, 12)).isRight(), isTrue);
    expect((await save(key, 'ملاحظتي')).isRight(), isTrue);
    final row = await db.select(db.wirdJournals).getSingle();
    expect(row.note, 'ملاحظتي');
    expect(row.helpJuz, 12);
    expect(row.pendingSync, isTrue);
    expect(await db.select(db.homeReadings).get(), isEmpty);

    uid = 'another-reader';
    expect((await repository.watch(key).first).isLeft(), isTrue);
    expect((await save(key, 'تعديل')).isLeft(), isTrue);
    final otherKey = (khatmaId: key.khatmaId, cycle: key.cycle, uid: uid);
    final other = await repository.watch(otherKey).first;
    expect(other.getOrElse(() => throw StateError('Missing journal')), (
      note: '',
      helpPending: false,
    ));
  });

  test(
    'notifier emits the local journal and autosaves without a network',
    () async {
      services.registerSingleton(WatchWirdJournalUseCase(repository));
      services.registerSingleton(SaveWirdNoteUseCase(repository));
      addTearDown(() => services.reset());
      final container = ProviderContainer.test();
      final provider = wirdProvider(key);
      final listener = container.listen(provider, (_, _) {});
      expect(await container.read(provider.future), (
        note: '',
        helpPending: false,
      ));
      final updated = listener.read();
      final note = container.read(provider.notifier).saveNote('ملاحظتي');
      expect(await note, isNull);
      expect(updated.requireValue.note, isEmpty);
      final saved = await repository.watch(key).first;
      expect(
        saved.getOrElse(() => throw StateError('Missing journal')).note,
        'ملاحظتي',
      );
    },
  );
}

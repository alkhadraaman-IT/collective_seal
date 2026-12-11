import 'dart:async';

import 'package:collective_seal/core/auth/session_coordinator.dart';
import 'package:collective_seal/core/errors/failure.dart';
import 'package:collective_seal/features/account/data/account_local_data_source.dart';
import 'package:collective_seal/features/account/data/account_remote_data_source.dart';
import 'package:collective_seal/features/account/data/account_repository_impl.dart';
import 'package:collective_seal/features/account/domain/account_profile.dart';
import 'package:collective_seal/features/account/domain/account_use_cases.dart';
import 'package:collective_seal/features/account/presentation/account_notifier.dart';
import 'package:collective_seal/features/khatma/data/khatma_database.dart';
import 'package:collective_seal/features/khatma/data/khatma_model.dart';
import 'package:collective_seal/features/khatma/domain/khatma.dart';
import 'package:collective_seal/features/home/data/home_local_data_source.dart';
import 'package:collective_seal/features/home/data/home_remote_data_source.dart';
import 'package:collective_seal/features/home/data/home_sync.dart';
import 'package:collective_seal/features/khatma/data/khatma_local_data_source.dart';
import 'package:collective_seal/features/khatma/data/khatma_remote_data_source.dart';
import 'package:collective_seal/features/khatma/data/khatma_sync_queue.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:drift/drift.dart'
    show
        ApplyInterceptor,
        QueryExecutor,
        QueryInterceptor,
        TransactionExecutor,
        Value;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _DatabaseInterceptor extends QueryInterceptor {
  bool failNextCommit = false;
  Future<void> Function()? beforeReadingInsert;

  @override
  Future<void> commitTransaction(TransactionExecutor inner) async {
    if (failNextCommit) {
      failNextCommit = false;
      throw Exception('Test commit failure');
    }
    await super.commitTransaction(inner);
  }

  @override
  Future<int> runInsert(
    QueryExecutor executor,
    String statement,
    List<Object?> args,
  ) async {
    if (statement.contains('INSERT OR IGNORE') &&
        statement.contains('home_readings')) {
      await beforeReadingInsert?.call();
    }
    return super.runInsert(executor, statement, args);
  }
}

class _AccountRemote implements AccountRemoteDataSource {
  final changes = StreamController<AccountSession?>.broadcast();
  bool offline = false;
  bool failSignOut = false;
  Future<void> Function()? onSignOut;

  @override
  AccountSession? current = (uid: 'first', email: 'first@example.com');

  @override
  Stream<AccountSession?> get sessions => Stream.multi((output) {
    output.add(current);
    final listener = changes.stream.listen(output.add);
    output.onCancel = listener.cancel;
  });

  @override
  Future<String?> fetchName(String uid) async {
    if (offline) throw TimeoutException('offline');
    return uid == 'first' ? 'أحمد' : 'نور';
  }

  @override
  Future<void> signOut() async {
    if (failSignOut) throw Exception('failed');
    await onSignOut?.call();
    change(null);
  }

  void change(AccountSession? session) {
    current = session;
    changes.add(session);
  }
}

class _HomeWorkerRemote implements HomeRemoteDataSource {
  final started = Completer<void>();
  final completion = Completer<void>();
  int calls = 0;

  @override
  String get uid => 'first';

  @override
  Stream<String?> get accountChanges => Stream.value(uid);

  @override
  Future<HomeRemoteSnapshot> fetch(SessionToken session, DateTime now) async =>
      const HomeRemoteSnapshot([]);

  @override
  Future<void> syncReading(SessionToken session, HomeReading reading) async {
    if (++calls != 1) return;
    started.complete();
    await completion.future;
  }
}

class _KhatmaWorkerRemote implements KhatmaRemoteDataSource {
  final started = Completer<void>();
  final completion = Completer<void>();
  final attempted = <String>[];
  bool holdFirst = true;

  @override
  String get uid => 'first';

  @override
  Stream<String?> get accountChanges => Stream.value(uid);

  @override
  Future<KhatmaProfile> profile(String uid, {required bool cached}) =>
      throw UnimplementedError();

  @override
  Future<void> create(
    KhatmaModel khatma,
    KhatmaMember creator, {
    required void Function() validateSession,
  }) async {
    validateSession();
    attempted.add(khatma.id);
    if (!holdFirst || attempted.length != 1) return;
    started.complete();
    await completion.future;
  }
}

KhatmaModel _group(String id, {KhatmaSync sync = KhatmaSync.pending}) =>
    KhatmaModel(
      id: id,
      name: id,
      type: KhatmaType.weekly,
      gender: KhatmaGender.female,
      adminId: 'first',
      startDate: DateTime.utc(2026, 12, 5),
      joinCode: 'code',
      sync: sync,
    );

const _creator = KhatmaProfile(
  uid: 'first',
  name: 'نور',
  gender: KhatmaGender.female,
);

void main() {
  late KhatmaDatabase db;
  late _DatabaseInterceptor interceptor;
  late AccountLocalDataSource local;
  late _AccountRemote remote;
  late AccountRepositoryImpl repository;
  late List<String> retries;
  late SessionCoordinator sessions;

  setUp(() {
    interceptor = _DatabaseInterceptor();
    db = KhatmaDatabase(NativeDatabase.memory().interceptWith(interceptor));
    local = AccountLocalDataSource(db);
    remote = _AccountRemote();
    retries = [];
    sessions = SessionCoordinator(
      () => remote.current?.uid,
      remote.sessions.map((session) => session?.uid),
    );
    repository = AccountRepositoryImpl(local, remote, (session) async {
      retries.add(session.uid);
    }, sessions);
  });

  tearDown(() async {
    await sessions.close();
    await remote.changes.close();
    await db.close();
  });

  test(
    'sign-out checks pending data and clears only the confirmed UID',
    () async {
      for (final uid in ['first', 'second']) {
        await local.cacheName(uid, uid, () => true);
        await db
            .into(db.wirdJournals)
            .insert(
              WirdJournalsCompanion.insert(
                khatmaId: 'group',
                cycle: 1,
                uid: uid,
                pendingSync: const Value(true),
              ),
            );
      }

      final signOut = SignOutAccountUseCase(repository);
      final check = await signOut();
      final confirmation = check
          .getOrElse(() => throw StateError('check failed'))
          .confirmation;
      expect(confirmation, isNotNull);
      expect(remote.current?.uid, 'first');
      await RetryAccountSyncUseCase(repository)();
      expect(retries, ['first']);
      expect(await local.hasPending('first'), isTrue);

      final result = await signOut(confirmation: confirmation);
      expect(
        result.getOrElse(() => throw StateError('sign-out failed')),
        AccountSignOut.signedOut,
      );
      expect(remote.current, isNull);
      expect(await local.hasPending('first'), isFalse);
      expect(await local.watchName('first').first, isNull);
      expect(await local.hasPending('second'), isTrue);
      expect(await local.watchName('second').first, 'second');
    },
  );

  test(
    'notifier emits cached data offline and follows the current UID',
    () async {
      await local.cacheName('first', 'أحمد', () => true);
      remote.offline = true;
      final container = ProviderContainer(
        overrides: [
          watchAccountProvider.overrideWithValue(
            WatchAccountUseCase(repository),
          ),
        ],
      );
      final offline = Completer<AccountProfile>();
      final second = Completer<AccountProfile>();
      final listener = container.listen(accountProvider, (_, next) {
        final profile = next.value;
        if (profile == null) return;
        if (!offline.isCompleted && profile.isOffline) {
          offline.complete(profile);
        }
        if (!second.isCompleted && profile.name == 'نور') {
          second.complete(profile);
        }
      });
      try {
        expect(
          await offline.future.timeout(const Duration(seconds: 5)),
          const AccountProfile(
            name: 'أحمد',
            email: 'first@example.com',
            isOffline: true,
          ),
        );
        remote.offline = false;
        remote.change((uid: 'second', email: 'second@example.com'));
        expect(
          await second.future.timeout(const Duration(seconds: 5)),
          const AccountProfile(name: 'نور', email: 'second@example.com'),
        );
      } finally {
        listener.close();
        container.dispose();
      }
    },
  );

  test('auth sign-out failure rolls back account data', () async {
    await local.cacheName('first', 'أحمد', () => true);
    remote.failSignOut = true;
    final result = await SignOutAccountUseCase(repository)();
    expect(
      result.fold<Object>((failure) => failure, (status) => status),
      isA<Failure>(),
    );
    expect(await local.watchName('first').first, 'أحمد');
  });

  test(
    'pending readings and khatma creation each require confirmation',
    () async {
      final now = DateTime.utc(2026, 12, 5);
      final group = KhatmaModel(
        id: 'group',
        name: 'ختمة',
        type: KhatmaType.weekly,
        gender: KhatmaGender.female,
        adminId: 'first',
        startDate: now,
        joinCode: 'code',
        sync: KhatmaSync.pending,
      );
      await db.into(db.khatmasTable).insert(group.toDrift());

      final signOut = SignOutAccountUseCase(repository);
      Future<void> checkConfirmation() async {
        final result = await signOut();
        expect(
          result.getOrElse(() => throw StateError('check failed')).confirmation,
          isNotNull,
        );
        expect(remote.current?.uid, 'first');
      }

      await checkConfirmation();
      await db
          .update(db.khatmasTable)
          .write(const KhatmasTableCompanion(sync: Value(KhatmaSync.synced)));
      await db
          .into(db.homeReadings)
          .insert(
            HomeReading(
              khatmaId: group.id,
              assignmentId: '1_first',
              cycle: 1,
              uid: 'first',
              slot: 1,
              juz: 2,
              doneAt: now,
              pendingSync: true,
            ),
          );
      await checkConfirmation();
    },
  );
  test(
    'confirmation is invalid after an account switch or same UID re-entry',
    () async {
      await db.into(db.khatmasTable).insert(_group('pending').toDrift());
      final first = remote.current!;
      final result = await repository.signOut();
      final confirmation = result
          .getOrElse(() => throw StateError('check failed'))
          .confirmation!;
      final switched = sessions.sessions.firstWhere(
        (token) => token?.uid == 'second',
      );
      remote.change((uid: 'second', email: 'second@example.com'));
      await switched;
      expect(
        (await repository.signOut(confirmation: confirmation)).isLeft(),
        isTrue,
      );
      final reentered = sessions.sessions.firstWhere(
        (token) => token?.uid == 'first',
      );
      remote.change(first);
      await reentered;
      expect(
        (await repository.signOut(confirmation: confirmation)).isLeft(),
        isTrue,
      );
      expect(await local.hasPending('first'), isTrue);
    },
  );

  test('foreground writes and duplicate sign-out are blocked while Auth is pending', () async {
    final authStarted = Completer<void>();
    final authCompletion = Completer<void>();
    remote.onSignOut = () {
      authStarted.complete();
      return authCompletion.future;
    };
    final old = sessions.capture('first', 'test')!;
    final signOut = repository.signOut();
    await authStarted.future;
    try {
      expect(sessions.capture('first', 'test write'), isNull);
      expect(sessions.allows(old, 'test queued write'), isFalse);
      expect((await repository.signOut()).isLeft(), isTrue);
    } finally {
      authCompletion.complete();
    }
    expect((await signOut).isRight(), isTrue);
    expect(remote.current, isNull);
  });

  test('confirmed discard fences both workers, even after re-entry with the same UID', () async {
    final first = remote.current!;
    final khatmaLocal = KhatmaLocalDataSource(db);
    final homeLocal = HomeLocalDataSource(db);
    final homeRemote = _HomeWorkerRemote();
    final khatmaRemote = _KhatmaWorkerRemote();
    final home = HomeSync(homeLocal, homeRemote, sessions);
    final queue = KhatmaSyncQueue(khatmaLocal, khatmaRemote, sessions);
    final group = _group('reading', sync: KhatmaSync.synced);
    final pending = _group('creation');

    Future<void> seed() async {
      await khatmaLocal.create(group, _creator);
      await khatmaLocal.create(pending, _creator);
      await homeLocal.saveReading('first', 'reading', 1, group.startDate);
    }

    await seed();
    final session = sessions.capture('first', 'test')!;
    final oldHome = home.submit(session);
    final queuedHome = home.submit(session);
    final oldKhatma = queue.flush(session);
    await Future.wait([homeRemote.started.future, khatmaRemote.started.future]);
    final result = await repository.signOut();
    final confirmation = result
        .getOrElse(() => throw StateError('check failed'))
        .confirmation!;
    expect(
      (await repository
              .signOut(confirmation: confirmation)
              .timeout(const Duration(seconds: 5)))
          .getOrElse(() => throw StateError('sign-out failed')),
      AccountSignOut.signedOut,
    );
    expect(await db.select(db.homeReadings).get(), isEmpty);
    expect(await db.select(db.khatmasTable).get(), isEmpty);

    final reentered = sessions.sessions.firstWhere(
      (token) => token?.uid == 'first',
    );
    remote.change(first);
    final replacement = (await reentered)!;
    await seed();
    homeRemote.completion.complete();
    khatmaRemote.completion.completeError(
      FirebaseException(plugin: 'cloud_firestore', code: 'permission-denied'),
    );
    await Future.wait([oldHome, queuedHome, oldKhatma]);
    expect(homeRemote.calls, 1);
    expect(khatmaRemote.attempted, ['creation']);
    expect((await homeLocal.pending('first')).single.pendingSync, isTrue);
    expect((await khatmaLocal.queued('first')).single.id, 'creation');

    await Future.wait([home.submit(replacement), queue.flush(replacement)]);
    expect(await homeLocal.pending('first'), isEmpty);
    expect(await khatmaLocal.queued('first'), isEmpty);
  });

  test('missing Khatma creator leaves its row pending and does not starve other groups', () async {
    final khatmaLocal = KhatmaLocalDataSource(db);
    final remote = _KhatmaWorkerRemote()..holdFirst = false;
    final queue = KhatmaSyncQueue(khatmaLocal, remote, sessions);
    await db.into(db.khatmasTable).insert(_group('missing').toDrift());
    await khatmaLocal.create(_group('valid'), _creator);
    await queue.flush(sessions.capture('first', 'test')!);
    expect(remote.attempted, ['valid']);
    expect((await khatmaLocal.queued('first')).single.id, 'missing');
  });

  test(
    'startup finishes interrupted cleanup without an active account',
    () async {
      await local.cacheName('first', 'نور', () => true);
      await local.cacheName('second', 'أحمد', () => true);
      await local.recordCleanup('first');
      remote.change(null);
      await repository.recoverPendingSignOut();
      expect(await local.pendingCleanup(), isNull);
      expect(await local.watchName('first').first, isNull);
      expect(await local.watchName('second').first, 'أحمد');
    },
  );
  test(
    'a Drift commit failure after Auth signs out is recovered while signed out',
    () async {
      await local.cacheName('first', 'نور', () => true);
      await local.cacheName('second', 'أحمد', () => true);
      remote.onSignOut = () async => interceptor.failNextCommit = true;

      expect((await repository.signOut()).isLeft(), isTrue);
      expect(remote.current, isNull);
      expect(sessions.cleanupUid, 'first');
      expect(await local.pendingCleanup(), 'first');
      expect(await local.watchName('first').first, 'نور');

      await repository.retrySync();
      expect(sessions.cleanupUid, isNull);
      expect(await local.pendingCleanup(), isNull);
      expect(await local.watchName('first').first, isNull);
      expect(await local.watchName('second').first, 'أحمد');
    },
  );

  test(
    'the sign-out pending check includes an already admitted Drift write',
    () async {
      final khatma = _group('reading', sync: KhatmaSync.synced);
      await KhatmaLocalDataSource(db).create(khatma, _creator);
      final insertEntered = Completer<void>();
      final allowInsert = Completer<void>();
      interceptor.beforeReadingInsert = () {
        insertEntered.complete();
        return allowInsert.future;
      };
      final session = sessions.capture('first', 'test')!;
      final save = HomeLocalDataSource(db).saveReading(
        'first',
        'reading',
        1,
        khatma.startDate,
        isCurrent: () => sessions.allows(session, 'test admitted reading'),
      );
      await insertEntered.future.timeout(const Duration(seconds: 5));
      final signOut = repository.signOut();
      expect(sessions.capture('first', 'test second save'), isNull);
      allowInsert.complete();
      await save;
      final result = (await signOut).getOrElse(
        () => throw StateError('sign-out failed'),
      );
      expect(result.confirmation, isNotNull);
      expect(remote.current?.uid, 'first');
      expect(await local.hasPending('first'), isTrue);
    },
  );
  test(
    'sign-out retains a shared group and the other account membership',
    () async {
      final group = _group('shared', sync: KhatmaSync.synced);
      await KhatmaLocalDataSource(db).create(group, _creator);
      const otherMember = KhatmaMember(
        khatmaId: 'shared',
        uid: 'second',
        slot: 1,
        displayName: 'أحمد',
        role: 'member',
        standby: false,
      );
      await db.into(db.khatmaMembers).insert(otherMember);
      expect((await repository.signOut()).isRight(), isTrue);
      expect((await db.select(db.khatmasTable).getSingle()).id, 'shared');
      expect(await db.select(db.khatmaMembers).getSingle(), otherMember);
    },
  );
}

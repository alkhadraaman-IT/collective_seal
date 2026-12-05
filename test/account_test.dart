import 'dart:async';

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
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _AccountRemote implements AccountRemoteDataSource {
  final changes = StreamController<AccountSession?>.broadcast();
  bool offline = false;
  bool failSignOut = false;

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
    change(null);
  }

  void change(AccountSession? session) {
    current = session;
    changes.add(session);
  }
}

void main() {
  late KhatmaDatabase db;
  late AccountLocalDataSource local;
  late _AccountRemote remote;
  late AccountRepositoryImpl repository;
  late List<String> retries;

  setUp(() {
    db = KhatmaDatabase(NativeDatabase.memory());
    local = AccountLocalDataSource(db);
    remote = _AccountRemote();
    retries = [];
    repository = AccountRepositoryImpl(local, remote, (uid) async {
      retries.add(uid);
    });
  });

  tearDown(() async {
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
      expect(
        check.getOrElse(() => throw StateError('check failed')),
        AccountSignOut.confirmationRequired,
      );
      expect(remote.current?.uid, 'first');
      await RetryAccountSyncUseCase(repository)();
      expect(retries, ['first']);
      expect(await local.hasPending('first'), isTrue);

      final result = await signOut(discardPending: true);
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
          result.getOrElse(() => throw StateError('check failed')),
          AccountSignOut.confirmationRequired,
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
}

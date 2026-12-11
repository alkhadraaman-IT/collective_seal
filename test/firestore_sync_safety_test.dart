import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collective_seal/core/auth/session_coordinator.dart';
import 'package:collective_seal/core/errors/failure.dart';
import 'package:collective_seal/features/home/data/firestore_home_data_source.dart';
import 'package:collective_seal/features/home/data/home_local_data_source.dart';
import 'package:collective_seal/features/home/data/home_local_snapshot.dart';
import 'package:collective_seal/features/home/data/home_repository_impl.dart';
import 'package:collective_seal/features/home/data/home_sync.dart';
import 'package:collective_seal/features/home/domain/home_use_cases.dart';
import 'package:collective_seal/features/khatma/data/khatma_database.dart';
import 'package:collective_seal/features/khatma/data/khatma_local_data_source.dart';
import 'package:collective_seal/features/khatma/data/khatma_model.dart';
import 'package:collective_seal/features/khatma/data/khatma_remote_data_source.dart';
import 'package:collective_seal/features/khatma/domain/khatma.dart';
import 'package:drift/native.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_test/flutter_test.dart';

typedef _Data = Map<String, dynamic>;

class _Firestore extends Fake implements FirebaseFirestore {
  final documents = <String, _Data>{};
  final queryIds = <String, List<String>>{};
  final errors = <String, String>{};
  final writes = <String>[];
  Future<void> Function(String)? beforeRead;
  Future<void> Function()? beforeRetry;

  Future<_Data?> read(String path) async {
    await beforeRead?.call(path);
    check(path);
    return documents[path];
  }

  void check(String path) {
    final error = errors[path];
    if (error != null) {
      throw FirebaseException(plugin: 'cloud_firestore', code: error);
    }
  }

  @override
  CollectionReference<_Data> collection(String path) => _Collection(this, path);

  @override
  Future<T> runTransaction<T>(
    TransactionHandler<T> transactionHandler, {
    Duration timeout = const Duration(seconds: 30),
    int maxAttempts = 5,
  }) async {
    for (var attempt = 0; attempt < maxAttempts; attempt++) {
      final transaction = _Transaction(this);
      final result = await transactionHandler(transaction);
      final retry = beforeRetry;
      if (attempt == 0 && retry != null) {
        await retry();
        continue;
      }
      if (transaction.reads.entries.any(
        (entry) => documents[entry.key] != entry.value,
      )) {
        continue;
      }
      documents.addAll(transaction.staged);
      writes.addAll(transaction.staged.keys);
      return result;
    }
    throw StateError('Transaction retry limit exceeded');
  }
}

typedef _Filter = bool Function(String, _Data);

// ignore: subtype_of_sealed_class
class _Collection extends Fake implements CollectionReference<_Data> {
  _Collection(this.store, this.path, [this.filters = const []]);

  final _Firestore store;
  final List<_Filter> filters;
  @override
  final String path;

  @override
  DocumentReference<_Data> doc([String? path]) =>
      _Document(store, '${this.path}/$path');

  @override
  Future<QuerySnapshot<_Data>> get([GetOptions? options]) async {
    store.check(path);
    final ids =
        store.queryIds[path] ??
        [
          for (final key in store.documents.keys)
            if (key.startsWith('$path/') &&
                !key.substring(path.length + 1).contains('/'))
              key.substring(path.length + 1),
        ];
    return _Query([
      for (final id in ids)
        if (store.documents['$path/$id'] ?? {} case final data
            when filters.every((filter) => filter(id, data)))
          _QueryDocument(id, data),
    ]);
  }

  @override
  Query<_Data> where(
    Object field, {
    Object? isEqualTo,
    Object? isNotEqualTo,
    Object? isLessThan,
    Object? isLessThanOrEqualTo,
    Object? isGreaterThan,
    Object? isGreaterThanOrEqualTo,
    Object? arrayContains,
    Iterable<Object?>? arrayContainsAny,
    Iterable<Object?>? whereIn,
    Iterable<Object?>? whereNotIn,
    bool? isNull,
  }) => _filtered((id, data) {
    final value = field == FieldPath.documentId ? id : data[field];
    return whereIn?.contains(value) ?? value == isEqualTo;
  });

  @override
  Query<_Data> orderBy(Object field, {bool descending = false}) => this;

  @override
  Query<_Data> startAt(Iterable<Object?> values) =>
      _filtered((id, _) => id.compareTo(values.single as String) >= 0);

  @override
  Query<_Data> endBefore(Iterable<Object?> values) =>
      _filtered((id, _) => id.compareTo(values.single as String) < 0);

  _Collection _filtered(_Filter filter) =>
      _Collection(store, path, [...filters, filter]);
}

// ignore: subtype_of_sealed_class
class _Document extends Fake implements DocumentReference<_Data> {
  _Document(this.store, this.path);

  final _Firestore store;
  @override
  final String path;
  @override
  String get id => path.substring(path.lastIndexOf('/') + 1);

  @override
  CollectionReference<_Data> collection(String collectionPath) =>
      _Collection(store, '$path/$collectionPath');

  @override
  Future<DocumentSnapshot<_Data>> get([GetOptions? options]) async =>
      _Snapshot<_Data>(await store.read(path));
}

// ignore: subtype_of_sealed_class
class _Snapshot<T extends Object?> extends Fake implements DocumentSnapshot<T> {
  _Snapshot(this.value);

  final T? value;

  @override
  bool get exists => value != null;

  @override
  T? data() => value;
}

// ignore: subtype_of_sealed_class
class _QueryDocument extends _Snapshot<_Data>
    implements QueryDocumentSnapshot<_Data> {
  _QueryDocument(this.id, _Data value) : super(value);

  @override
  final String id;

  @override
  _Data data() => value!;
}

class _Query extends Fake implements QuerySnapshot<_Data> {
  _Query(this.docs);

  @override
  final List<QueryDocumentSnapshot<_Data>> docs;
}

class _Transaction extends Fake implements Transaction {
  _Transaction(this.store);

  final _Firestore store;
  final staged = <String, _Data>{};
  final reads = <String, _Data?>{};

  @override
  Future<DocumentSnapshot<T>> get<T extends Object?>(
    DocumentReference<T> ref,
  ) async {
    final value = await store.read(ref.path);
    reads[ref.path] = value;
    return _Snapshot<T>(value as T?);
  }

  @override
  Transaction set<T>(DocumentReference<T> ref, T data, [SetOptions? options]) {
    staged[ref.path] = Map<String, dynamic>.from(data as Map);
    return this;
  }

  @override
  Transaction update(DocumentReference ref, Map<Object, Object?> data) {
    staged[ref.path] = {
      ...?reads[ref.path],
      ...Map<String, dynamic>.from(data),
    };
    return this;
  }
}

class _Auth extends Fake implements FirebaseAuth {
  @override
  User? currentUser = _User();
}

class _User extends Fake implements User {
  _User([this.uid = 'reader']);
  @override
  final String uid;
}

final _date = DateTime.utc(2026, 12, 5);
const _creator = KhatmaProfile(
  uid: 'reader',
  name: 'نور',
  gender: KhatmaGender.female,
);
KhatmaModel _group(String id, {String? name}) => KhatmaModel(
  id: id,
  name: name ?? id,
  adminId: 'reader',
  startDate: _date,
  type: KhatmaType.weekly,
  gender: KhatmaGender.female,
  joinCode: 'code',
  sync: KhatmaSync.synced,
);
KhatmaMember _member(String id) => KhatmaMember(
  khatmaId: id,
  uid: _creator.uid,
  slot: 0,
  displayName: _creator.name,
  role: 'admin',
  standby: false,
);

void _seedGroup(_Firestore store) {
  store.documents.addAll({
    'khatmas/group': _group('group').toFirestore(),
    'khatmas/group/slots/0': {'uid': 'reader'},
    'khatmas/group/slots/1': {'uid': 'other'},
    'khatmas/group/slots/3': {'uid': null},
    'khatmas/group/members/reader': {'slot': 0},
    'khatmas/group/members/other': {'slot': 1},
    'users/reader/memberships/group': {},
    'users/other/memberships/group': {},
  });
}

void main() {
  late _Firestore store;
  late _Auth auth;
  late SessionCoordinator sessions;
  late FirestoreKhatmaDataSource khatma;
  late SessionToken token;

  setUp(() {
    store = _Firestore();
    auth = _Auth();
    sessions = SessionCoordinator(
      () => auth.currentUser?.uid,
      const Stream.empty(),
    );
    khatma = FirestoreKhatmaDataSource(store, auth);
    token = sessions.capture('reader', 'test')!;
  });

  tearDown(() => sessions.close());

  test(
    'an understaffed cycle creates vacancies and a departure adds a seat',
    () async {
      _seedGroup(store);
      final db = KhatmaDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final home = HomeSync(
        HomeLocalDataSource(db),
        FirestoreHomeDataSource(store, khatma, sessions),
        sessions,
      );

      await home.refresh(token, _date.subtract(const Duration(seconds: 1)));
      expect(store.writes, isEmpty);
      expect((await db.select(db.vacantAssignments).get()), isEmpty);

      expect((await home.refresh(token, _date)).error, isNull);
      final card = (await HomeLocalSnapshot(
        db,
      ).snapshot('reader', _date)).khatmas.single;
      expect(card.vacantSeats, 28);
      expect(card.completedSlots, 0);
      expect(
        card.volunteerAssignments.map((row) => row.juz),
        orderedEquals([for (var juz = 3; juz <= 30; juz++) juz]),
      );
      expect(store.documents['khatmas/group/assignments/c1_s2'], {
        'cycle': 1,
        'slot': 2,
        'juz': 3,
        'uid': null,
        'readerUid': null,
        'status': 'شاغر',
      });

      store.documents['khatmas/group/readings/1_other'] = {
        'juz': 2,
        'doneAt': Timestamp.fromDate(_date),
      };
      store.documents['khatmas/group/readings/c1_s4'] = {
        'juz': 5,
        'uid': null,
        'doneAt': Timestamp.fromDate(_date),
      };
      store.documents.remove('khatmas/group/slots/1');
      store.documents.remove('khatmas/group/members/other');
      await home.refresh(token, _date);
      final updated = (await HomeLocalSnapshot(
        db,
      ).snapshot('reader', _date)).khatmas.single;
      expect(updated.vacantSeats, 29);
      expect(updated.completedSlots, 2);
      expect(updated.volunteerAssignments.first.isDone, isTrue);
      expect(updated.volunteerAssignments.first.canClaim, isFalse);
      expect(
        store.documents['khatmas/group/assignments/c1_s1']?['uid'],
        isNull,
      );
    },
  );

  test(
    'one member claims multiple Juz and their completions count once per seat',
    () async {
      _seedGroup(store);
      final db = KhatmaDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final local = HomeLocalDataSource(db);
      final remote = FirestoreHomeDataSource(store, khatma, sessions);
      await HomeSync(local, remote, sessions).refresh(token, _date);
      final repository = HomeRepositoryImpl(
        local,
        remote,
        sessions,
        clock: () => _date,
      );
      final claim = ClaimVacancyUseCase(repository);
      final mark = MarkReadingUseCase(repository);
      final snapshot = HomeLocalSnapshot(db);
      final card = (await snapshot.snapshot('reader', _date)).khatmas.single;

      expect((await claim(card, 2)).isRight(), isTrue);
      expect((await claim(card, 3)).isRight(), isTrue);
      expect((await claim(card, 2)).isRight(), isTrue);
      final claimed = (await snapshot.snapshot('reader', _date)).khatmas.single;
      expect(
        claimed.volunteerAssignments
            .where((row) => row.readerUid == 'reader')
            .map((row) => row.slot),
        [2, 3],
      );
      expect(claimed.vacantSeats, 28);

      for (final slot in [2, 3]) {
        expect((await mark(claimed, volunteerSlot: slot)).isRight(), isTrue);
      }
      await repository.syncPending(token);
      await HomeSync(local, remote, sessions).refresh(token, _date);
      final completed = (await snapshot.snapshot(
        'reader',
        _date,
      )).khatmas.single;
      expect(completed.completedSlots, 2);
      expect(completed.isDone, isFalse);
      expect(completed.vacantSeats, 28);
      expect(
        store.documents['khatmas/group/readings/c1_s2'],
        containsPair('uid', null),
      );
      expect(
        store.documents['khatmas/group/readings/c1_s3'],
        containsPair('readerUid', 'reader'),
      );
      expect(store.documents['khatmas/group/slots/3'], {'uid': null});
      expect(
        store.documents['khatmas/group/assignments/c1_s3'],
        containsPair('status', 'شاغر'),
      );
    },
  );

  test('concurrent claims of one seat commit once and the other transaction retries', () async {
    _seedGroup(store);
    final remote = FirestoreHomeDataSource(store, khatma, sessions);
    await remote.fetch(token, _date);
    final otherAuth = _Auth()..currentUser = _User('other');
    final otherSessions = SessionCoordinator(
      () => otherAuth.currentUser?.uid,
      const Stream.empty(),
    );
    addTearDown(otherSessions.close);
    final other = FirestoreHomeDataSource(
      store,
      FirestoreKhatmaDataSource(store, otherAuth),
      otherSessions,
    );
    final otherToken = otherSessions.capture('other', 'test')!;
    final bothRead = Completer<void>();
    var competingReads = 0;
    store.beforeRead = (path) async {
      if (path != 'khatmas/group/readings/c1_s2') return;
      if (++competingReads == 2) bothRead.complete();
      await bothRead.future;
    };

    Future<Object> claim(
      FirestoreHomeDataSource source,
      SessionToken session,
    ) async {
      try {
        return await source.claimVacancy(session, 'group', 1, 2, () => _date);
      } on Failure catch (failure) {
        return failure;
      }
    }

    store.writes.clear();
    final results = await Future.wait([
      claim(remote, token),
      claim(other, otherToken),
    ]);
    final winner = results.whereType<VacantAssignment>().single;
    final loser = results.whereType<Failure>().single;
    expect(loser.message, 'هذا الجزء غير متاح للتطوع الآن.');
    expect(store.writes, ['khatmas/group/assignments/c1_s2']);
    expect(
      store.documents[store.writes.single]?['readerUid'],
      winner.readerUid,
    );
    expect(competingReads, 3);
  });

  test('Home applies per-group denial and success while retaining a transient failure', () async {
    final db = KhatmaDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final local = HomeLocalDataSource(db);
    final sync = HomeSync(
      local,
      FirestoreHomeDataSource(store, khatma, sessions),
      sessions,
    );
    final khatmaLocal = KhatmaLocalDataSource(db);
    for (final id in ['revoked', 'kept', 'offline']) {
      await khatmaLocal.create(_group(id), _creator);
    }
    await local.saveReading('reader', 'revoked', 1, _date);
    await db
        .into(db.khatmaMembers)
        .insert(
          const KhatmaMember(
            khatmaId: 'revoked',
            uid: 'other',
            slot: 1,
            displayName: 'other',
            role: 'member',
            standby: false,
          ),
        );
    store.queryIds['users/reader/memberships'] = ['revoked', 'kept', 'offline'];
    store.errors['khatmas/offline'] = 'unavailable';
    for (final id in ['kept', 'revoked']) {
      store.documents['khatmas/$id'] = _group(
        id,
        name: 'updated',
      ).toFirestore();
      store.documents['khatmas/$id/members/reader'] = {
        'displayName': 'updated',
      };
      store.queryIds['khatmas/$id/slots'] = ['0'];
      store.documents['khatmas/$id/slots/0'] = {'uid': 'reader'};
    }
    store.errors['khatmas/revoked/readings'] = 'permission-denied';
    store.errors['users/reader/memberships'] = 'permission-denied';
    expect((await sync.refresh(token, _date)).error, isNotNull);
    expect(await db.select(db.khatmaMembers).get(), hasLength(4));

    store.errors.remove('users/reader/memberships');
    expect((await sync.refresh(token, _date)).offline, isTrue);
    final memberships = await db.select(db.khatmaMembers).get();
    expect(
      memberships.map((member) => (member.khatmaId, member.uid)),
      unorderedEquals([
        ('revoked', 'other'),
        ('kept', 'reader'),
        ('offline', 'reader'),
      ]),
    );
    expect(
      memberships
          .singleWhere((member) => member.khatmaId == 'kept')
          .displayName,
      'updated',
    );
    expect((await db.select(db.homeReadings).getSingle()).pendingSync, isTrue);
    expect(await local.pending('reader'), isEmpty);
    expect(store.writes, hasLength(29));
    expect(
      store.writes.every(
        (path) => path.startsWith('khatmas/kept/assignments/'),
      ),
      isTrue,
    );
  });

  test('Home ignores a group denial returned to a previous session', () async {
    final db = KhatmaDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final group = _group('group');
    await KhatmaLocalDataSource(db).create(group, _creator);
    final sync = HomeSync(
      HomeLocalDataSource(db),
      FirestoreHomeDataSource(store, khatma, sessions),
      sessions,
    );

    final readStarted = Completer<void>();
    final allowResult = Completer<void>();
    store.queryIds['users/reader/memberships'] = ['group'];
    store.errors['khatmas/group'] = 'permission-denied';
    store.beforeRead = (path) async {
      if (path != 'khatmas/group') return;
      readStarted.complete();
      await allowResult.future;
    };
    final oldRefresh = sync.refresh(token, _date);
    await readStarted.future.timeout(const Duration(seconds: 5));
    auth.currentUser = null;
    expect(sessions.allows(token, 'test departing session'), isFalse);
    auth.currentUser = _User();
    final replacement = sessions.capture('reader', 'test replacement session')!;
    expect(replacement, isNot(same(token)));

    allowResult.complete();
    await oldRefresh;
    expect((await db.select(db.khatmaMembers).getSingle()).uid, 'reader');
  });

  test(
    'Khatma validates after the creator lookup and on transaction retry',
    () async {
      final group = _group('creation');
      store.documents['users/reader'] = {'name': 'نور', 'gender': 'female'};
      void validate() => sessions.validate(token, 'test transaction');

      store.beforeRead = (path) async {
        if (path == 'users/reader') {
          auth.currentUser = null;
        }
      };
      await expectLater(
        khatma.create(group, _member(group.id), validateSession: validate),
        throwsA(isA<StaleSession>()),
      );
      expect(store.writes, isEmpty);

      auth.currentUser = _User();
      token = sessions.capture('reader', 'retry test')!;
      store.beforeRead = null;
      store.beforeRetry = () async {
        auth.currentUser = null;
      };
      await expectLater(
        khatma.create(group, _member(group.id), validateSession: validate),
        throwsA(isA<StaleSession>()),
      );
      expect(store.writes, isEmpty);

      auth.currentUser = _User();
      token = sessions.capture('reader', 'idempotency test')!;
      store.beforeRetry = null;
      await khatma.create(group, _member(group.id), validateSession: validate);
      await khatma.create(group, _member(group.id), validateSession: validate);
      expect(
        store.writes,
        unorderedEquals([
          'khatmas/creation',
          'khatmas/creation/slots/0',
          'khatmas/creation/members/reader',
          'users/reader/memberships/creation',
        ]),
      );
    },
  );
}

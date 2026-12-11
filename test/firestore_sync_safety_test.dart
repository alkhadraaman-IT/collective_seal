import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collective_seal/core/auth/session_coordinator.dart';
import 'package:collective_seal/features/home/data/firestore_home_data_source.dart';
import 'package:collective_seal/features/home/data/home_local_data_source.dart';
import 'package:collective_seal/features/home/data/home_sync.dart';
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
    var transaction = _Transaction(this);
    var result = await transactionHandler(transaction);
    final retry = beforeRetry;
    if (retry != null) {
      await retry();
      transaction = _Transaction(this);
      result = await transactionHandler(transaction);
    }
    documents.addAll(transaction.staged);
    writes.addAll(transaction.staged.keys);
    return result;
  }
}

// ignore: subtype_of_sealed_class
class _Collection extends Fake implements CollectionReference<_Data> {
  _Collection(this.store, this.path);

  final _Firestore store;
  @override
  final String path;

  @override
  DocumentReference<_Data> doc([String? path]) =>
      _Document(store, '${this.path}/$path');

  @override
  Future<QuerySnapshot<_Data>> get([GetOptions? options]) async {
    store.check(path);
    return _Query([
      for (final id in store.queryIds[path] ?? const <String>[])
        _QueryDocument(id, store.documents['$path/$id'] ?? {}),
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
  }) => this;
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

  @override
  Future<DocumentSnapshot<T>> get<T extends Object?>(
    DocumentReference<T> ref,
  ) async => _Snapshot<T>(await store.read(ref.path) as T?);

  @override
  Transaction set<T>(DocumentReference<T> ref, T data, [SetOptions? options]) {
    staged[ref.path] = Map<String, dynamic>.from(data as Map);
    return this;
  }
}

class _Auth extends Fake implements FirebaseAuth {
  @override
  User? currentUser = _User();
}

class _User extends Fake implements User {
  @override
  String get uid => 'reader';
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
    expect(store.writes, isEmpty);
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

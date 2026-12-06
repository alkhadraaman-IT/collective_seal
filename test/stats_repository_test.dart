import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collective_seal/core/errors/failure.dart';
import 'package:collective_seal/features/account/data/account_local_data_source.dart';
import 'package:collective_seal/features/khatma/data/khatma_database.dart';
import 'package:collective_seal/features/stats/data/stats_history_cache.dart';
import 'package:collective_seal/features/stats/data/stats_local_data_source.dart';
import 'package:collective_seal/features/stats/data/stats_remote_data_source.dart';
import 'package:collective_seal/features/stats/data/stats_repository_impl.dart';
import 'package:collective_seal/features/stats/domain/stats_state.dart';
import 'package:dartz/dartz.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/timezone.dart' as tz;

void main() {
  test(
    'uses departed-khatma history offline and ignores a replaced session',
    () async {
      final db = KhatmaDatabase(NativeDatabase.memory());
      final history = StatsHistoryCache(db);
      final local = StatsLocalDataSource(db);
      final remote = _Remote();
      final repository = StatsRepositoryImpl(
        local,
        history,
        remote,
        () async => tz.UTC,
      );
      final iterator = StreamIterator(repository.watch());
      addTearDown(() async {
        await iterator.cancel();
        await remote.controller.close();
        await db.close();
      });

      final now = DateTime.utc(2026, 12, 6);
      const key = (khatmaId: 'departed', cycle: 1, substituteFor: null);
      StatsHistory snapshot(String uid) => (
        assignments: [StatsAssignment(key, now)],
        readings: [
          StatsReading((khatmaId: key.khatmaId, id: '1_$uid'), key, now),
        ],
        complete: true,
      );
      await history.cache('second', snapshot('second'), () => true);
      final active = remote.request('first');
      final nextState = nextMatching(iterator, (state) => state.offline);
      remote.signIn('first');
      await active.started.future;
      remote.signIn('second');
      final offline = remote.request('second');
      await offline.started.future;
      offline.result.completeError(
        FirebaseException(plugin: 'cloud_firestore', code: 'unavailable'),
      );
      final state = await nextState;
      expect(state.read, 1);
      expect(state.active, 0);
      expect(state.completeHistory, isTrue);

      active.result.complete(snapshot('first'));
      await Future<void>.delayed(Duration.zero);
      expect((await local.snapshot('first', now)).history.readings, isEmpty);
      await AccountLocalDataSource(db).clear('second');
      expect((await local.snapshot('second', now)).history.readings, isEmpty);
    },
  );
}

Future<StatsState> nextMatching(
  StreamIterator<Either<Failure, StatsState>> iterator,
  bool Function(StatsState) matches,
) async {
  while (await iterator.moveNext()) {
    final state = iterator.current.fold(
      (failure) => throw failure,
      (value) => value,
    );
    if (matches(state)) return state;
  }
  throw StateError('Expected another statistics state');
}

class _Remote implements StatsRemoteDataSource {
  final controller = StreamController<String?>();
  final _requests = <String, _Request>{};

  @override
  String? uid;

  @override
  Stream<String?> get accounts => controller.stream;

  void signIn(String account) {
    uid = account;
    controller.add(account);
  }

  _Request request(String account) =>
      _requests.putIfAbsent(account, _Request.new);

  @override
  Future<StatsHistory> fetch(String uid) {
    final current = request(uid);
    current.started.complete();
    return current.result.future;
  }
}

class _Request {
  final started = Completer<void>();
  final result = Completer<StatsHistory>();
}

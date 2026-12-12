import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:drift/drift.dart';

import '../../../core/auth/session_coordinator.dart';
import '../../../core/errors/failure.dart';
import '../../../core/utils/app_logger.dart';
import '../../home/data/home_remote_data_source.dart';
import '../../khatma/data/khatma_database.dart';
import '../../khatma/domain/khatma.dart';
import '../domain/help_requests.dart';
import '../domain/wird_use_cases.dart';
import 'firestore_help_requests.dart';

class FirestoreDriftHelpRequestsRepository implements HelpRequestsRepository {
  const FirestoreDriftHelpRequestsRepository(
    this._db,
    this._journal,
    this._sessions,
    this._remote,
  );

  final KhatmaDatabase _db;
  final WirdRepository _journal;
  final SessionCoordinator _sessions;
  final HelpRequestsRemoteDataSource? _remote;
  static const _accountChanged = Failure('تغيّر الحساب. افتح الورد مجددًا.');
  static const _offline = Failure('يلزم الاتصال بالإنترنت لإتمام هذا الإجراء.');
  static const _error = Failure('تعذّر تحديث طلب المساعدة. حاول مجددًا.');

  @override
  Stream<Either<Failure, HelpFeed?>> watch(WirdKey key) async* {
    final session = _sessions.capture(key.uid, 'Help feed');
    final remote = _remote;
    if (session == null || remote == null) {
      yield right(null);
      return;
    }
    try {
      await for (final feed in remote.watch(key, session)) {
        yield right(
          _sessions.allows(session, 'Help feed result') ? feed : null,
        );
      }
    } on FirebaseException catch (error) {
      AppLogger.log('Help feed: ${error.code}');
      if (isHomeOffline(error) || error.code == 'permission-denied') {
        yield right(null);
      } else {
        yield left(_error);
      }
    } on Exception {
      yield left(_error);
    }
  }

  @override
  Future<Either<Failure, Unit>> request(
    WirdKey key,
    int juz,
    bool offline,
  ) async {
    final session = _sessions.capture(key.uid, 'Request help');
    if (session == null) return left(_accountChanged);
    final remote = _remote;
    if (!offline && remote != null) {
      final result = await _online(
        session,
        () => remote.create(key, juz, session),
      );
      if (result.fold((failure) => failure != _offline, (_) => true)) {
        return result;
      }
    }
    if (!_sessions.allows(session, 'Queue help')) return left(_accountChanged);
    return _journal.queueHelp(key, juz);
  }

  @override
  Future<Either<Failure, Unit>> claim(WirdKey key, HelpRequest request) =>
      _respond(
        key,
        request,
        (remote, session) => remote.claim(key, request, session),
      );

  @override
  Future<Either<Failure, Unit>> fulfill(WirdKey key, HelpRequest request) =>
      _respond(
        key,
        request,
        (remote, session) => remote.fulfill(key, request, session),
      );

  Future<Either<Failure, Unit>> _respond(
    WirdKey key,
    HelpRequest request,
    Future<void> Function(HelpRequestsRemoteDataSource, SessionToken) action,
  ) async {
    if (key.cycle != request.cycle || key.uid == request.requesterId) {
      return left(helpUnavailable);
    }
    final remote = _remote;
    if (remote == null) return left(_offline);
    final session = _sessions.capture(key.uid, 'Respond to help');
    if (session == null) return left(_accountChanged);
    return _online(session, () => action(remote, session));
  }

  Future<Either<Failure, Unit>> _online(
    SessionToken session,
    Future<void> Function() action,
  ) async {
    try {
      await action();
      _sessions.validate(session, 'Help action result');
      return right(unit);
    } on StaleSession {
      return left(_accountChanged);
    } on Failure catch (failure) {
      return left(failure);
    } on TimeoutException {
      return left(_offline);
    } on FirebaseException catch (error) {
      AppLogger.log('Help action: ${error.code}');
      return left(isHomeOffline(error) ? _offline : _error);
    } on Exception {
      return left(_error);
    }
  }

  Future<void> flush(SessionToken session) async {
    final remote = _remote;
    if (remote == null) return;
    _sessions.validate(session, 'Help queue start');
    final journal = _db.wirdJournals;
    final group = _db.khatmasTable;
    final member = _db.khatmaMembers;
    final rows =
        await (_db.select(journal).join([
              innerJoin(
                group,
                group.id.equalsExp(journal.khatmaId),
                useColumns: false,
              ),
              innerJoin(
                member,
                member.khatmaId.equalsExp(journal.khatmaId) &
                    member.uid.equalsExp(journal.uid),
                useColumns: false,
              ),
            ])..where(
              journal.uid.equals(session.uid) &
                  journal.pendingSync &
                  group.sync.equalsValue(KhatmaSync.synced),
            ))
            .get();
    for (final result in rows) {
      final row = result.readTable(journal);
      final juz = row.helpJuz;
      if (juz == null) continue;
      final key = (khatmaId: row.khatmaId, cycle: row.cycle, uid: row.uid);
      _sessions.validate(session, 'Help queue send');
      final outcome = await _online(
        session,
        () => remote.create(key, juz, session),
      );
      final failure = outcome.fold<Failure?>((failure) => failure, (_) => null);
      if (failure == _offline || failure == _accountChanged) return;
      if (failure != null && failure != helpUnavailable) continue;
      await _db.transaction(() async {
        _sessions.validate(session, 'Help queue acknowledgement');
        await (_db.update(journal)..where(
              (entry) =>
                  entry.khatmaId.equals(row.khatmaId) &
                  entry.cycle.equals(row.cycle) &
                  entry.uid.equals(row.uid) &
                  entry.helpJuz.equals(juz) &
                  entry.pendingSync,
            ))
            .write(
              const WirdJournalsCompanion(
                pendingSync: Value(false),
                helpJuz: Value(null),
              ),
            );
      });
    }
  }
}

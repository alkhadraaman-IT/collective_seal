import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';

import '../../../core/auth/session_coordinator.dart';
import '../../../core/errors/failure.dart';
import '../../../core/utils/app_logger.dart';
import '../domain/member_roster.dart';
import '../domain/member_roster_use_cases.dart';
import 'member_roster_local_data_source.dart';
import 'member_roster_remote_data_source.dart';

class MemberRosterRepositoryImpl implements MemberRosterRepository {
  MemberRosterRepositoryImpl(
    this._local,
    this._remote, {
    DateTime Function()? now,
    this.sessions,
  }) : _now = now ?? DateTime.now;

  final MemberRosterLocalDataSource _local;
  final MemberRosterRemoteDataSource? _remote;
  final DateTime Function() _now;
  final SessionCoordinator? sessions;
  final _inFlight =
      <(RosterKey, SessionToken?), Future<Either<Failure, RosterConnection>>>{};

  bool _isCurrent(RosterKey key, SessionToken? session) =>
      _remote?.uid == key.adminId &&
      (sessions == null ||
          session != null && sessions!.allows(session, 'Roster access'));

  @override
  Stream<String?> watchSession() =>
      sessions?.sessions.map((session) => session?.uid) ??
      _remote?.accountChanges ??
      Stream.value(null);

  @override
  Stream<Either<Failure, MemberRosterSnapshot?>> watch(
    RosterKey key,
    String query,
  ) async* {
    final session = sessions?.capture(key.adminId, 'Roster watch');
    if (!_isCurrent(key, session)) {
      yield const Left(rosterAccessDenied);
      return;
    }
    try {
      await for (final snapshot in _local.watch(key, query)) {
        if (!_isCurrent(key, session)) return;
        yield Right(snapshot);
      }
    } catch (_) {
      AppLogger.log('MemberRosterRepositoryImpl.watch: failed');
      yield const Left(Failure('تعذّرت قراءة قائمة الأعضاء المحفوظة.'));
    }
  }

  @override
  Future<Either<Failure, RosterConnection>> refresh(RosterKey key) {
    final session = sessions?.capture(key.adminId, 'Roster refresh');
    final request = (key, session);
    return _inFlight.putIfAbsent(
      request,
      () => _refresh(key, session).whenComplete(() {
        _inFlight.remove(request);
      }),
    );
  }

  Future<Either<Failure, RosterConnection>> _refresh(
    RosterKey key,
    SessionToken? session,
  ) async {
    final remote = _remote;
    bool isCurrent() => _isCurrent(key, session);
    if (remote == null || !isCurrent()) {
      return const Left(rosterAccessDenied);
    }
    try {
      final snapshot = await remote
          .fetch(key, _now())
          .timeout(const Duration(seconds: 10));
      if (!isCurrent()) return const Left(rosterAccessDenied);
      await _local.replace(key, snapshot, isCurrent);
      return const Right(RosterConnection.online);
    } on Failure catch (failure) {
      if (failure == rosterAccessDenied) return _deny(key, isCurrent);
      return Left(failure);
    } on TimeoutException {
      return const Right(RosterConnection.offline);
    } on FirebaseException catch (error) {
      return switch (error.code) {
        'permission-denied' || 'unauthenticated' => _deny(key, isCurrent),
        'unavailable' ||
        'deadline-exceeded' ||
        'network-request-failed' => const Right(RosterConnection.offline),
        _ => const Left(Failure('تعذّر تحديث قائمة الأعضاء.')),
      };
    } catch (_) {
      AppLogger.log('MemberRosterRepositoryImpl.refresh: failed');
      return const Left(Failure('تعذّر تحديث قائمة الأعضاء.'));
    }
  }

  Future<Either<Failure, RosterConnection>> _deny(
    RosterKey key,
    bool Function() isCurrent,
  ) async {
    try {
      await _local.clear(key, isCurrent: isCurrent);
    } catch (_) {
      AppLogger.log('MemberRosterRepositoryImpl.clear: failed');
    }
    return const Left(rosterAccessDenied);
  }
}

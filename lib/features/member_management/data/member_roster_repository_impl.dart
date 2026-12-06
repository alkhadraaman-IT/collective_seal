import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';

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
  }) : _now = now ?? DateTime.now;

  final MemberRosterLocalDataSource _local;
  final MemberRosterRemoteDataSource? _remote;
  final DateTime Function() _now;
  final _inFlight = <RosterKey, Future<Either<Failure, RosterConnection>>>{};

  @override
  Stream<String?> watchSession() =>
      _remote?.accountChanges ?? Stream.value(null);

  @override
  Stream<Either<Failure, MemberRosterSnapshot?>> watch(
    RosterKey key,
    String query,
  ) async* {
    if (_remote?.uid != key.adminId) {
      yield const Left(rosterAccessDenied);
      return;
    }
    try {
      await for (final snapshot in _local.watch(key, query)) {
        if (_remote?.uid != key.adminId) return;
        yield Right(snapshot);
      }
    } catch (_) {
      AppLogger.log('MemberRosterRepositoryImpl.watch: failed');
      yield const Left(Failure('تعذّرت قراءة قائمة الأعضاء المحفوظة.'));
    }
  }

  @override
  Future<Either<Failure, RosterConnection>> refresh(RosterKey key) =>
      _inFlight.putIfAbsent(
        key,
        () => _refresh(key).whenComplete(() {
          _inFlight.remove(key);
        }),
      );

  Future<Either<Failure, RosterConnection>> _refresh(RosterKey key) async {
    final remote = _remote;
    if (remote == null || remote.uid != key.adminId) {
      return const Left(rosterAccessDenied);
    }
    try {
      final snapshot = await remote
          .fetch(key, _now())
          .timeout(const Duration(seconds: 10));
      if (remote.uid != key.adminId) return const Left(rosterAccessDenied);
      await _local.replace(key, snapshot, () => remote.uid == key.adminId);
      return const Right(RosterConnection.online);
    } on Failure catch (failure) {
      if (failure == rosterAccessDenied) return _deny(key);
      return Left(failure);
    } on TimeoutException {
      return const Right(RosterConnection.offline);
    } on FirebaseException catch (error) {
      return switch (error.code) {
        'permission-denied' || 'unauthenticated' => _deny(key),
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

  Future<Either<Failure, RosterConnection>> _deny(RosterKey key) async {
    try {
      await _local.clear(key);
    } catch (_) {
      AppLogger.log('MemberRosterRepositoryImpl.clear: failed');
    }
    return const Left(rosterAccessDenied);
  }
}

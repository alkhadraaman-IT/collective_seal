import 'dart:async';

import 'package:dartz/dartz.dart';

import '../../../core/errors/failure.dart';
import '../domain/home_state.dart';
import 'home_local_snapshot.dart';
import 'home_sync.dart';

class HomeWatch {
  const HomeWatch(this._local, this._sync, this._clock);

  final HomeLocalSnapshot _local;
  final HomeSync _sync;
  final DateTime Function() _clock;

  Stream<Either<Failure, HomeState>> watch(String uid) =>
      Stream.multi((output) {
        HomeConnection? connection;
        Timer? boundary;
        var stopped = false;
        var refreshing = false;
        var revision = 0;
        late final Future<void> Function() refresh;

        Future<void> emit() async {
          final version = ++revision;
          try {
            final state = await _local.snapshot(uid, _clock());
            if (stopped || version != revision) return;
            boundary?.cancel();
            if (state.khatmas.isNotEmpty) {
              final end = state.khatmas
                  .map((card) => card.cycle.end)
                  .reduce((a, b) => a.isBefore(b) ? a : b);
              boundary = Timer(end.difference(_clock()), () {
                unawaited(emit());
                unawaited(refresh());
              });
            }
            if (state.khatmas.isEmpty && connection == null) return;
            final error = connection?.error;
            output.add(
              state.khatmas.isEmpty && error != null
                  ? left(Failure(error))
                  : right(
                      HomeState(
                        name: state.name,
                        khatmas: state.khatmas,
                        isOffline: connection?.offline ?? false,
                        syncError: error,
                      ),
                    ),
            );
          } on Exception {
            if (!stopped && version == revision) {
              output.add(left(const Failure('تعذّر فتح الختمات المحفوظة.')));
            }
          }
        }

        refresh = () async {
          if (refreshing) return;
          refreshing = true;
          try {
            connection = await _sync.refresh(uid, _clock());
            if (!stopped) await emit();
          } finally {
            refreshing = false;
          }
        };

        final changes = _local.changes().listen(
          (_) => unawaited(emit()),
          onError: (Object _) {
            if (!stopped) {
              output.add(left(const Failure('تعذّر فتح الختمات المحفوظة.')));
            }
          },
        );
        final timer = Timer.periodic(
          const Duration(minutes: 1),
          (_) => unawaited(refresh()),
        );
        unawaited(refresh());
        output.onCancel = () {
          stopped = true;
          timer.cancel();
          boundary?.cancel();
          return changes.cancel();
        };
      });
}

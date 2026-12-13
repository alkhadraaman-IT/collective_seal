import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/di/injection_container.dart';
import '../../../core/utils/app_logger.dart';
import '../domain/member_roster.dart';
import '../domain/member_roster_use_cases.dart';

part 'member_roster_notifier.g.dart';

@riverpod
WatchRosterSessionUseCase watchRosterSessionUseCase(Ref ref) => services();

@riverpod
WatchMemberRosterUseCase watchMemberRosterUseCase(Ref ref) => services();

@riverpod
RefreshMemberRosterUseCase refreshMemberRosterUseCase(Ref ref) => services();

@riverpod
Stream<String?> rosterSession(Ref ref) =>
    ref.watch(watchRosterSessionUseCaseProvider)();

@riverpod
class MemberSearch extends _$MemberSearch {
  @override
  String build(RosterKey key) => '';

  void update(String query) => state = query.trim();
}

@riverpod
class MemberRoster extends _$MemberRoster {
  @override
  Stream<MemberRosterSnapshot?> build(RosterKey key) {
    AppLogger.log('MemberRoster: initialized');
    listenSelf((previous, next) {
      AppLogger.log(
        next.when(
          data: (snapshot) => snapshot == null
              ? 'MemberRoster: no cache'
              : 'MemberRoster: loaded',
          error: (_, _) => 'MemberRoster: error',
          loading: () => 'MemberRoster: loading',
        ),
      );
    });
    final query = ref.watch(memberSearchProvider(key));
    return ref
        .watch(watchMemberRosterUseCaseProvider)(key, query)
        .map(
          (result) =>
              result.fold((failure) => throw failure, (snapshot) => snapshot),
        );
  }
}

@Riverpod(retry: noRosterRetry)
Future<RosterConnection> rosterConnection(Ref ref, RosterKey key) async {
  final result = await ref.watch(refreshMemberRosterUseCaseProvider)(key);
  return result.fold((failure) => throw failure, (connection) => connection);
}

Duration? noRosterRetry(int retryCount, Object error) => null;

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/di/injection_container.dart';
import '../../../core/errors/failure.dart';
import '../../../core/utils/app_logger.dart';
import '../domain/account_profile.dart';
import '../domain/account_use_cases.dart';

part 'account_notifier.g.dart';

@riverpod
WatchAccountUseCase watchAccount(Ref ref) => services();

@riverpod
SignOutAccountUseCase signOutAccount(Ref ref) => services();

@riverpod
RetryAccountSyncUseCase retryAccountSync(Ref ref) => services();

@riverpod
class Account extends _$Account {
  @override
  Stream<AccountProfile> build() {
    AppLogger.log('Account: initialized');
    listenSelf((previous, next) {
      AppLogger.log(
        next.when(
          loading: () => 'Account: loading',
          error: (_, _) => 'Account: error',
          data: (profile) =>
              profile.isOffline ? 'Account: offline' : 'Account: loaded',
        ),
      );
    });
    return ref
        .watch(watchAccountProvider)()
        .map(
          (result) =>
              result.fold((failure) => throw failure, (profile) => profile),
        );
  }

  Future<AccountSignOut> signOut({bool discardPending = false}) async {
    final result = await ref.read(signOutAccountProvider)(
      discardPending: discardPending,
    );
    return result.fold((Failure failure) => throw failure, (status) => status);
  }

  Future<void> retrySync() => ref.read(retryAccountSyncProvider)();
}

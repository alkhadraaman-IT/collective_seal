import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/di/injection_container.dart';
import '../../../core/errors/failure.dart';
import '../../../core/utils/app_logger.dart';
import '../domain/home_state.dart';
import '../domain/home_use_cases.dart';

part 'home_notifier.g.dart';

@riverpod
WatchHomeUseCase watchHomeUseCase(Ref ref) => services();

@riverpod
MarkReadingUseCase markReadingUseCase(Ref ref) => services();

@riverpod
class Home extends _$Home {
  @override
  Stream<HomeState> build() {
    AppLogger.log('Home: initialized');
    listenSelf((previous, next) {
      AppLogger.log(
        next.when(
          data: (data) => data.isOffline ? 'Home: offline' : 'Home: loaded',
          error: (_, _) => 'Home: error',
          loading: () => 'Home: loading',
        ),
      );
    });
    return ref
        .watch(watchHomeUseCaseProvider)()
        .map(
          (result) => result.fold((failure) => throw failure, (data) => data),
        );
  }

  Future<Failure?> markRead(HomeKhatma khatma, {int? volunteerSlot}) async {
    // The Home stream publishes dua eligibility when sync confirms the reading.
    final result = await ref.read(markReadingUseCaseProvider)(
      khatma,
      volunteerSlot: volunteerSlot,
    );
    return result.fold((failure) => failure, (_) => null);
  }
}

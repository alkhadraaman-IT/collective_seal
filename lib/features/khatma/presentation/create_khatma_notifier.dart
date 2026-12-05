import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/di/injection_container.dart';
import '../../../core/utils/app_logger.dart';
import '../domain/khatma.dart';
import '../domain/khatma_use_cases.dart';

part 'create_khatma_notifier.g.dart';

@riverpod
CreateKhatmaUseCase createKhatmaUseCase(Ref ref) => services();

@riverpod
WatchKhatmaUseCase watchKhatmaUseCase(Ref ref) => services();

@riverpod
Stream<Khatma> savedKhatma(Ref ref, String id) {
  return ref
      .watch(watchKhatmaUseCaseProvider)(id)
      .map(
        (result) => result.fold((failure) => throw failure, (khatma) => khatma),
      );
}

@riverpod
class CreateKhatma extends _$CreateKhatma {
  @override
  FutureOr<Khatma?> build() {
    AppLogger.log('CreateKhatma: initialized');
    return null;
  }

  Future<void> submit(KhatmaDraft draft) async {
    if (state.isLoading || state.value != null) return;
    state = const AsyncLoading();
    AppLogger.log('CreateKhatma: saving');
    final result = await ref.read(createKhatmaUseCaseProvider)(draft);
    if (!ref.mounted) return;
    state = result.fold(
      (failure) => AsyncError(failure, StackTrace.current),
      (khatma) => AsyncData(khatma),
    );
    AppLogger.log(
      state.hasError ? 'CreateKhatma: failed' : 'CreateKhatma: saved locally',
    );
  }

  void reset() {
    state = const AsyncData(null);
    AppLogger.log('CreateKhatma: reset');
  }
}

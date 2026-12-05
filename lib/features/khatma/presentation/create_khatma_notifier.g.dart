// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_khatma_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(createKhatmaUseCase)
final createKhatmaUseCaseProvider = CreateKhatmaUseCaseProvider._();

final class CreateKhatmaUseCaseProvider
    extends
        $FunctionalProvider<
          CreateKhatmaUseCase,
          CreateKhatmaUseCase,
          CreateKhatmaUseCase
        >
    with $Provider<CreateKhatmaUseCase> {
  CreateKhatmaUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'createKhatmaUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$createKhatmaUseCaseHash();

  @$internal
  @override
  $ProviderElement<CreateKhatmaUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CreateKhatmaUseCase create(Ref ref) {
    return createKhatmaUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CreateKhatmaUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CreateKhatmaUseCase>(value),
    );
  }
}

String _$createKhatmaUseCaseHash() =>
    r'76b9fafa0dd1f489ff6037bf2ac99aee44bb9bbf';

@ProviderFor(watchKhatmaUseCase)
final watchKhatmaUseCaseProvider = WatchKhatmaUseCaseProvider._();

final class WatchKhatmaUseCaseProvider
    extends
        $FunctionalProvider<
          WatchKhatmaUseCase,
          WatchKhatmaUseCase,
          WatchKhatmaUseCase
        >
    with $Provider<WatchKhatmaUseCase> {
  WatchKhatmaUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'watchKhatmaUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$watchKhatmaUseCaseHash();

  @$internal
  @override
  $ProviderElement<WatchKhatmaUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  WatchKhatmaUseCase create(Ref ref) {
    return watchKhatmaUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WatchKhatmaUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WatchKhatmaUseCase>(value),
    );
  }
}

String _$watchKhatmaUseCaseHash() =>
    r'69d5f93752a0277bc8fa7daf93213e6b0ee57ab8';

@ProviderFor(savedKhatma)
final savedKhatmaProvider = SavedKhatmaFamily._();

final class SavedKhatmaProvider
    extends $FunctionalProvider<AsyncValue<Khatma>, Khatma, Stream<Khatma>>
    with $FutureModifier<Khatma>, $StreamProvider<Khatma> {
  SavedKhatmaProvider._({
    required SavedKhatmaFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'savedKhatmaProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$savedKhatmaHash();

  @override
  String toString() {
    return r'savedKhatmaProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<Khatma> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<Khatma> create(Ref ref) {
    final argument = this.argument as String;
    return savedKhatma(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SavedKhatmaProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$savedKhatmaHash() => r'07001a80731b82841da05c9c3c13d5378a39ab89';

final class SavedKhatmaFamily extends $Family
    with $FunctionalFamilyOverride<Stream<Khatma>, String> {
  SavedKhatmaFamily._()
    : super(
        retry: null,
        name: r'savedKhatmaProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SavedKhatmaProvider call(String id) =>
      SavedKhatmaProvider._(argument: id, from: this);

  @override
  String toString() => r'savedKhatmaProvider';
}

@ProviderFor(CreateKhatma)
final createKhatmaProvider = CreateKhatmaProvider._();

final class CreateKhatmaProvider
    extends $AsyncNotifierProvider<CreateKhatma, Khatma?> {
  CreateKhatmaProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'createKhatmaProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$createKhatmaHash();

  @$internal
  @override
  CreateKhatma create() => CreateKhatma();
}

String _$createKhatmaHash() => r'30b36e765010383367cac2c2737c0fad408d5c0f';

abstract class _$CreateKhatma extends $AsyncNotifier<Khatma?> {
  FutureOr<Khatma?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Khatma?>, Khatma?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Khatma?>, Khatma?>,
              AsyncValue<Khatma?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

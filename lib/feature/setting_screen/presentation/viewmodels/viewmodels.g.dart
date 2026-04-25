// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'viewmodels.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Viewmodels)
final viewmodelsProvider = ViewmodelsProvider._();

final class ViewmodelsProvider
    extends $AsyncNotifierProvider<Viewmodels, void> {
  ViewmodelsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'viewmodelsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$viewmodelsHash();

  @$internal
  @override
  Viewmodels create() => Viewmodels();
}

String _$viewmodelsHash() => r'fa4236d6200cbc2534790cc9d3b7a548e9efa02c';

abstract class _$Viewmodels extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

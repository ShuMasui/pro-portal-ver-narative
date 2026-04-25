// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recording_state.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(RecordingStateNotifier)
final recordingStateProvider = RecordingStateNotifierProvider._();

final class RecordingStateNotifierProvider
    extends $NotifierProvider<RecordingStateNotifier, RecordingState> {
  RecordingStateNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recordingStateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recordingStateNotifierHash();

  @$internal
  @override
  RecordingStateNotifier create() => RecordingStateNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RecordingState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RecordingState>(value),
    );
  }
}

String _$recordingStateNotifierHash() =>
    r'1f55fb200befa31764cc67f172ae8b831ecc8fa8';

abstract class _$RecordingStateNotifier extends $Notifier<RecordingState> {
  RecordingState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<RecordingState, RecordingState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<RecordingState, RecordingState>,
              RecordingState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

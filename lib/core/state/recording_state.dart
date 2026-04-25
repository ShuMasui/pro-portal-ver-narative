import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'recording_state.g.dart';

@immutable
class RecordingState {
  const RecordingState._({
    required this.isPermitted,
    required this.isRecording,
    required this.filePath,
    required this.startedAt,
  });

  final bool isPermitted;
  final bool isRecording;
  final String? filePath;
  final DateTime startedAt;

  factory RecordingState.init() {
    return RecordingState._(
      isPermitted: false,
      isRecording: false,
      filePath: null,
      startedAt: DateTime.now(),
    );
  }

  RecordingState copyWith({
    bool? isPermitted,
    bool? isRecording,
    bool? isPaused,
    String? filePath,
    DateTime? startedAt,
  }) {
    return RecordingState._(
      isPermitted: isPermitted ?? this.isPermitted,
      isRecording: isRecording ?? this.isRecording,
      filePath: filePath ?? this.filePath,
      startedAt: startedAt ?? this.startedAt,
    );
  }
}

@riverpod
class RecordingStateNotifier extends _$RecordingStateNotifier {
  @override
  RecordingState build() {
    return RecordingState.init();
  }

  void resetState() {
    state = RecordingState.init();
  }

  void permitRecording() {
    state = state.copyWith(isPermitted: true);
  }

  void startRecording(String filePath) {
    state = state.copyWith(
      isRecording: true,
      filePath: filePath,
      startedAt: DateTime.now(),
    );
  }

  void stopRecording() {
    state = state.copyWith(isRecording: false);
  }
}

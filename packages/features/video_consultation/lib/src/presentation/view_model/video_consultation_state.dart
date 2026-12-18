import 'package:equatable/equatable.dart';

import '../../domain/entities/consultation_call.dart';

/// View status for the video_consultation feature.
enum VideoConsultationStatus { initial, loading, success, failure }

/// View state for the video_consultation feature.
class VideoConsultationState extends Equatable {
  /// Creates the state.
  const VideoConsultationState({
    this.status = VideoConsultationStatus.initial,
    this.items = const <ConsultationCall>[],
    this.errorMessage,
  });

  /// Current status.
  final VideoConsultationStatus status;

  /// Loaded ConsultationCalls.
  final List<ConsultationCall> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  VideoConsultationState copyWith({
    VideoConsultationStatus? status,
    List<ConsultationCall>? items,
    String? errorMessage,
  }) =>
      VideoConsultationState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}

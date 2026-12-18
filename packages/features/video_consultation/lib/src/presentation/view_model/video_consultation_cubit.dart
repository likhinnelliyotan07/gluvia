import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/consultation_call.dart';
import '../../domain/repositories/video_consultation_repository.dart';
import 'video_consultation_state.dart';

/// View model for the video_consultation feature.
///
/// Kept intentionally small: loading and mutating through the repository.
class VideoConsultationCubit extends Cubit<VideoConsultationState> {
  /// Creates the cubit.
  VideoConsultationCubit({required VideoConsultationRepository repository})
      : _repository = repository,
        super(const VideoConsultationState());

  final VideoConsultationRepository _repository;

  /// Loads the available ConsultationCalls.
  Future<void> load() async {
    emit(state.copyWith(status: VideoConsultationStatus.loading));
    try {
      final items = await _repository.getConsultationCalls();
      emit(state.copyWith(
          status: VideoConsultationStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: VideoConsultationStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// StartConsultationCall.
  Future<void> startConsultationCall(ConsultationCall consultationCall) async {
    // TODO(video_consultation): emit progress states and reload after mutation.
    await _repository.startConsultationCall(consultationCall);
  }
}

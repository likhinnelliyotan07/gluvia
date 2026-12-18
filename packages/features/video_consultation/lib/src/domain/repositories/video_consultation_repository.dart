import '../entities/consultation_call.dart';

/// Contract for the video_consultation repository.
abstract class VideoConsultationRepository {
  /// Loads the available ConsultationCalls.
  Future<List<ConsultationCall>> getConsultationCalls();

  /// StartConsultationCall.
  Future<void> startConsultationCall(ConsultationCall consultationCall);
}

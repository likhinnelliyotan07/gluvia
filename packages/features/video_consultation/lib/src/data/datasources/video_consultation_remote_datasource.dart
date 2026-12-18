import '../models/consultation_call_model.dart';

/// Remote data source contract for the video_consultation feature.
abstract class VideoConsultationRemoteDatasource {
  /// Fetches the remote list of ConsultationCalls.
  Future<List<ConsultationCallModel>> fetchConsultationCalls();

  /// StartConsultationCall remotely.
  Future<void> startConsultationCall(ConsultationCallModel model);
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class VideoConsultationRemoteDatasourceImpl
    implements VideoConsultationRemoteDatasource {
  /// Creates the datasource.
  const VideoConsultationRemoteDatasourceImpl();

  @override
  Future<List<ConsultationCallModel>> fetchConsultationCalls() async {
    // TODO(data): fetch from the remote backend.
    return const <ConsultationCallModel>[];
  }

  @override
  Future<void> startConsultationCall(ConsultationCallModel model) async {
    // TODO(data): persist to the remote backend.
  }
}

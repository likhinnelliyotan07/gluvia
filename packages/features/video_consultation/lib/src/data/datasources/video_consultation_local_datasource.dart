import '../models/consultation_call_model.dart';

/// Local cache contract for the video_consultation feature.
abstract class VideoConsultationLocalDatasource {
  /// Reads cached ConsultationCalls.
  Future<List<ConsultationCallModel>> cachedConsultationCalls();

  /// Caches a list of ConsultationCalls.
  Future<void> cacheConsultationCalls(List<ConsultationCallModel> models);
}

/// In-memory placeholder cache.
///
/// TODO(data): back this with the glstorage local storage service.
class VideoConsultationLocalDatasourceImpl
    implements VideoConsultationLocalDatasource {
  final Map<String, ConsultationCallModel> _cache =
      <String, ConsultationCallModel>{};

  @override
  Future<List<ConsultationCallModel>> cachedConsultationCalls() async =>
      _cache.values.toList(growable: false);

  @override
  Future<void> cacheConsultationCalls(
      List<ConsultationCallModel> models) async {
    _cache
      ..clear()
      ..addEntries(models.map((model) => MapEntry(model.id, model)));
  }
}

import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/consultation_call.dart';
import '../../domain/repositories/video_consultation_repository.dart';
import '../datasources/video_consultation_local_datasource.dart';
import '../datasources/video_consultation_remote_datasource.dart';
import '../models/consultation_call_model.dart';

/// Implementation of [VideoConsultationRepository].
class VideoConsultationRepositoryImpl implements VideoConsultationRepository {
  /// Creates the repository.
  VideoConsultationRepositoryImpl({
    required VideoConsultationRemoteDatasource remote,
    VideoConsultationLocalDatasource? local,
  })  : _remote = remote,
        _local = local;

  final VideoConsultationRemoteDatasource _remote;
  final VideoConsultationLocalDatasource? _local;

  @override
  Future<List<ConsultationCall>> getConsultationCalls() async {
    try {
      final models = await _remote.fetchConsultationCalls();
      await _local?.cacheConsultationCalls(models);
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      final cached = await _local?.cachedConsultationCalls() ??
          const <ConsultationCallModel>[];
      if (cached.isNotEmpty) {
        return cached.map((model) => model.toEntity()).toList();
      }
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> startConsultationCall(ConsultationCall consultationCall) async {
    // TODO(data): optimistic local update and remote persistence.
    await _remote.startConsultationCall(
        ConsultationCallModel.fromEntity(consultationCall));
  }
}

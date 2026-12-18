import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/consultation_record.dart';
import '../../domain/repositories/consultations_repository.dart';
import '../datasources/consultations_remote_datasource.dart';

/// Implementation of [ConsultationsRepository].
class ConsultationsRepositoryImpl implements ConsultationsRepository {
  /// Creates the repository.
  ConsultationsRepositoryImpl({required ConsultationsRemoteDatasource remote})
      : _remote = remote;

  final ConsultationsRemoteDatasource _remote;

  @override
  Future<List<ConsultationRecord>> getConsultationRecords() async {
    try {
      final models = await _remote.fetchConsultationRecords();
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> scheduleConsultation(
      ConsultationRecord consultationRecord) async {
    // TODO(data): persist through the remote backend.
  }
}

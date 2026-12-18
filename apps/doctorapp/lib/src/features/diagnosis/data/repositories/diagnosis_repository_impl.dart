import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/diagnosis_record.dart';
import '../../domain/repositories/diagnosis_repository.dart';
import '../datasources/diagnosis_remote_datasource.dart';

/// Implementation of [DiagnosisRepository].
class DiagnosisRepositoryImpl implements DiagnosisRepository {
  /// Creates the repository.
  DiagnosisRepositoryImpl({required DiagnosisRemoteDatasource remote})
      : _remote = remote;

  final DiagnosisRemoteDatasource _remote;

  @override
  Future<List<DiagnosisRecord>> getDiagnosisRecords() async {
    try {
      final models = await _remote.fetchDiagnosisRecords();
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> saveDiagnosisRecord(DiagnosisRecord diagnosisRecord) async {
    // TODO(data): persist through the remote backend.
  }
}

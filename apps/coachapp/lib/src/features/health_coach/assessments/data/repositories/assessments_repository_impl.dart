import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/assessment_record.dart';
import '../../domain/repositories/assessments_repository.dart';
import '../datasources/assessments_remote_datasource.dart';

/// Implementation of [AssessmentsRepository].
class AssessmentsRepositoryImpl implements AssessmentsRepository {
  /// Creates the repository.
  AssessmentsRepositoryImpl({required AssessmentsRemoteDatasource remote})
      : _remote = remote;

  final AssessmentsRemoteDatasource _remote;

  @override
  Future<List<AssessmentRecord>> getAssessmentRecords() async {
    try {
      final models = await _remote.fetchAssessmentRecords();
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> saveAssessmentRecord(AssessmentRecord assessmentRecord) async {
    // TODO(data): persist through the remote backend.
  }
}

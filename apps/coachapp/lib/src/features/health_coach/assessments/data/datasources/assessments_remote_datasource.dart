import '../models/assessment_record_model.dart';

/// Remote data source contract for the assessments feature.
abstract class AssessmentsRemoteDatasource {
  /// Fetches the remote list of AssessmentRecords.
  Future<List<AssessmentRecordModel>> fetchAssessmentRecords();
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class AssessmentsRemoteDatasourceImpl implements AssessmentsRemoteDatasource {
  /// Creates the datasource.
  const AssessmentsRemoteDatasourceImpl();

  @override
  Future<List<AssessmentRecordModel>> fetchAssessmentRecords() async {
    // TODO(data): fetch from the remote backend.
    return const <AssessmentRecordModel>[];
  }
}

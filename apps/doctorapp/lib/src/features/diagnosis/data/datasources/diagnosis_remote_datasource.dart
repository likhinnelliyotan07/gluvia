import '../models/diagnosis_record_model.dart';

/// Remote data source contract for the diagnosis feature.
abstract class DiagnosisRemoteDatasource {
  /// Fetches the remote list of DiagnosisRecords.
  Future<List<DiagnosisRecordModel>> fetchDiagnosisRecords();
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class DiagnosisRemoteDatasourceImpl implements DiagnosisRemoteDatasource {
  /// Creates the datasource.
  const DiagnosisRemoteDatasourceImpl();

  @override
  Future<List<DiagnosisRecordModel>> fetchDiagnosisRecords() async {
    // TODO(data): fetch from the remote backend.
    return const <DiagnosisRecordModel>[];
  }
}

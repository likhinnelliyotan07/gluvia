import '../models/clinical_record_model.dart';

/// Remote data source contract for the clinical_records feature.
abstract class ClinicalRecordsRemoteDatasource {
  /// Fetches the remote list of ClinicalRecords.
  Future<List<ClinicalRecordModel>> fetchClinicalRecords();

  /// SaveClinicalRecord remotely.
  Future<void> saveClinicalRecord(ClinicalRecordModel model);
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class ClinicalRecordsRemoteDatasourceImpl
    implements ClinicalRecordsRemoteDatasource {
  /// Creates the datasource.
  const ClinicalRecordsRemoteDatasourceImpl();

  @override
  Future<List<ClinicalRecordModel>> fetchClinicalRecords() async {
    // TODO(data): fetch from the remote backend.
    return const <ClinicalRecordModel>[];
  }

  @override
  Future<void> saveClinicalRecord(ClinicalRecordModel model) async {
    // TODO(data): persist to the remote backend.
  }
}

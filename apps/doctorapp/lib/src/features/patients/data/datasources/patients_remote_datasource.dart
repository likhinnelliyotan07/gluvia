import '../models/patient_summary_model.dart';

/// Remote data source contract for the patients feature.
abstract class PatientsRemoteDatasource {
  /// Fetches the remote list of PatientSummaries.
  Future<List<PatientSummaryModel>> fetchPatientSummaries();
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class PatientsRemoteDatasourceImpl implements PatientsRemoteDatasource {
  /// Creates the datasource.
  const PatientsRemoteDatasourceImpl();

  @override
  Future<List<PatientSummaryModel>> fetchPatientSummaries() async {
    // TODO(data): fetch from the remote backend.
    return const <PatientSummaryModel>[];
  }
}

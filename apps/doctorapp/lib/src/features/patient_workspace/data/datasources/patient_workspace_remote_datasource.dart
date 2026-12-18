import '../models/patient_workspace_model.dart';

/// Remote data source contract for the patient_workspace feature.
abstract class PatientWorkspaceRemoteDatasource {
  /// Fetches the remote list of PatientWorkspaces.
  Future<List<PatientWorkspaceModel>> fetchPatientWorkspaces();
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class PatientWorkspaceRemoteDatasourceImpl
    implements PatientWorkspaceRemoteDatasource {
  /// Creates the datasource.
  const PatientWorkspaceRemoteDatasourceImpl();

  @override
  Future<List<PatientWorkspaceModel>> fetchPatientWorkspaces() async {
    // TODO(data): fetch from the remote backend.
    return const <PatientWorkspaceModel>[];
  }
}

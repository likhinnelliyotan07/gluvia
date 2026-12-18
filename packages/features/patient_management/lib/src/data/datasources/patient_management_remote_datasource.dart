import '../models/patient_profile_model.dart';

/// Remote data source contract for the patient_management feature.
abstract class PatientManagementRemoteDatasource {
  /// Fetches the remote list of PatientProfiles.
  Future<List<PatientProfileModel>> fetchPatientProfiles();

  /// SavePatientProfile remotely.
  Future<void> savePatientProfile(PatientProfileModel model);
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class PatientManagementRemoteDatasourceImpl
    implements PatientManagementRemoteDatasource {
  /// Creates the datasource.
  const PatientManagementRemoteDatasourceImpl();

  @override
  Future<List<PatientProfileModel>> fetchPatientProfiles() async {
    // TODO(data): fetch from the remote backend.
    return const <PatientProfileModel>[];
  }

  @override
  Future<void> savePatientProfile(PatientProfileModel model) async {
    // TODO(data): persist to the remote backend.
  }
}

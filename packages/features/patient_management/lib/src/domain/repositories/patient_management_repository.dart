import '../entities/patient_profile.dart';

/// Contract for the patient_management repository.
abstract class PatientManagementRepository {
  /// Loads the available PatientProfiles.
  Future<List<PatientProfile>> getPatientProfiles();

  /// SavePatientProfile.
  Future<void> savePatientProfile(PatientProfile patientProfile);
}

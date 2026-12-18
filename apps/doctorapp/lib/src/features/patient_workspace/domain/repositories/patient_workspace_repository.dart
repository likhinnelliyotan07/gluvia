import '../entities/patient_workspace.dart';

/// Contract for the patient_workspace repository.
abstract class PatientWorkspaceRepository {
  /// Loads the available PatientWorkspaces.
  Future<List<PatientWorkspace>> getPatientWorkspaces();

  /// SavePatientWorkspace.
  Future<void> savePatientWorkspace(PatientWorkspace patientWorkspace);
}

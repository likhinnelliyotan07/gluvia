import '../entities/patient_summary.dart';

/// Contract for the patients repository.
abstract class PatientsRepository {
  /// Loads the available PatientSummaries.
  Future<List<PatientSummary>> getPatientSummaries();

  /// EnrollPatient.
  Future<void> enrollPatient(PatientSummary patientSummary);
}

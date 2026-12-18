import 'package:glcore/glcore.dart';

import '../entities/patient_summary.dart';
import '../repositories/patients_repository.dart';

/// EnrollPatient use case for a single patientSummary.
class EnrollPatient extends UseCase<void, PatientSummary> {
  /// Creates the use case.
  EnrollPatient(this._repository);

  final PatientsRepository _repository;

  @override
  Future<void> call(PatientSummary params) => _repository.enrollPatient(params);
}

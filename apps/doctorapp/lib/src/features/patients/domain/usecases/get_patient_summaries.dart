import 'package:glcore/glcore.dart';

import '../entities/patient_summary.dart';
import '../repositories/patients_repository.dart';

/// Loads the list of PatientSummaries.
class GetPatientSummaries extends UseCase<List<PatientSummary>, NoParams> {
  /// Creates the use case.
  GetPatientSummaries(this._repository);

  final PatientsRepository _repository;

  @override
  Future<List<PatientSummary>> call(NoParams params) =>
      _repository.getPatientSummaries();
}

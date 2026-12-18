import 'package:glcore/glcore.dart';

import '../entities/patient_profile.dart';
import '../repositories/patient_management_repository.dart';

/// Loads the list of PatientProfiles.
class GetPatientProfiles extends UseCase<List<PatientProfile>, NoParams> {
  /// Creates the use case.
  GetPatientProfiles(this._repository);

  final PatientManagementRepository _repository;

  @override
  Future<List<PatientProfile>> call(NoParams params) =>
      _repository.getPatientProfiles();
}

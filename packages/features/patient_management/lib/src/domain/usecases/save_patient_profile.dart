import 'package:glcore/glcore.dart';

import '../entities/patient_profile.dart';
import '../repositories/patient_management_repository.dart';

/// SavePatientProfile.
class SavePatientProfile extends UseCase<void, PatientProfile> {
  /// Creates the use case.
  SavePatientProfile(this._repository);

  final PatientManagementRepository _repository;

  @override
  Future<void> call(PatientProfile params) =>
      _repository.savePatientProfile(params);
}

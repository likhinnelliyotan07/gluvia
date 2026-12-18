import 'package:glcore/glcore.dart';

import '../entities/managed_doctor.dart';
import '../repositories/doctor_management_repository.dart';

/// Loads the list of ManagedDoctors.
class GetManagedDoctors extends UseCase<List<ManagedDoctor>, NoParams> {
  /// Creates the use case.
  GetManagedDoctors(this._repository);

  final DoctorManagementRepository _repository;

  @override
  Future<List<ManagedDoctor>> call(NoParams params) =>
      _repository.getManagedDoctors();
}

import 'package:glcore/glcore.dart';

import '../entities/managed_doctor.dart';
import '../repositories/doctor_management_repository.dart';

/// UpdateManagedDoctor use case for a single managedDoctor.
class UpdateManagedDoctor extends UseCase<void, ManagedDoctor> {
  /// Creates the use case.
  UpdateManagedDoctor(this._repository);

  final DoctorManagementRepository _repository;

  @override
  Future<void> call(ManagedDoctor params) =>
      _repository.updateManagedDoctor(params);
}

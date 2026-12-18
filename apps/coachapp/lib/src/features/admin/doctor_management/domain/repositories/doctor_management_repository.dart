import '../entities/managed_doctor.dart';

/// Contract for the doctor_management repository.
abstract class DoctorManagementRepository {
  /// Loads the available ManagedDoctors.
  Future<List<ManagedDoctor>> getManagedDoctors();

  /// UpdateManagedDoctor.
  Future<void> updateManagedDoctor(ManagedDoctor managedDoctor);
}

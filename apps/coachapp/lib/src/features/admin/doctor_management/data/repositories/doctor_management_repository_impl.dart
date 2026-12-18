import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/managed_doctor.dart';
import '../../domain/repositories/doctor_management_repository.dart';
import '../datasources/doctor_management_remote_datasource.dart';

/// Implementation of [DoctorManagementRepository].
class DoctorManagementRepositoryImpl implements DoctorManagementRepository {
  /// Creates the repository.
  DoctorManagementRepositoryImpl(
      {required DoctorManagementRemoteDatasource remote})
      : _remote = remote;

  final DoctorManagementRemoteDatasource _remote;

  @override
  Future<List<ManagedDoctor>> getManagedDoctors() async {
    try {
      final models = await _remote.fetchManagedDoctors();
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> updateManagedDoctor(ManagedDoctor managedDoctor) async {
    // TODO(data): persist through the remote backend.
  }
}

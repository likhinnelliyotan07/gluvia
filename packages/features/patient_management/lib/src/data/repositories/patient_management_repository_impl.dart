import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/patient_profile.dart';
import '../../domain/repositories/patient_management_repository.dart';
import '../datasources/patient_management_local_datasource.dart';
import '../datasources/patient_management_remote_datasource.dart';
import '../models/patient_profile_model.dart';

/// Implementation of [PatientManagementRepository].
class PatientManagementRepositoryImpl implements PatientManagementRepository {
  /// Creates the repository.
  PatientManagementRepositoryImpl({
    required PatientManagementRemoteDatasource remote,
    PatientManagementLocalDatasource? local,
  })  : _remote = remote,
        _local = local;

  final PatientManagementRemoteDatasource _remote;
  final PatientManagementLocalDatasource? _local;

  @override
  Future<List<PatientProfile>> getPatientProfiles() async {
    try {
      final models = await _remote.fetchPatientProfiles();
      await _local?.cachePatientProfiles(models);
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      final cached = await _local?.cachedPatientProfiles() ??
          const <PatientProfileModel>[];
      if (cached.isNotEmpty) {
        return cached.map((model) => model.toEntity()).toList();
      }
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> savePatientProfile(PatientProfile patientProfile) async {
    // TODO(data): optimistic local update and remote persistence.
    await _remote
        .savePatientProfile(PatientProfileModel.fromEntity(patientProfile));
  }
}

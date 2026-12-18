import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/patient_workspace.dart';
import '../../domain/repositories/patient_workspace_repository.dart';
import '../datasources/patient_workspace_remote_datasource.dart';

/// Implementation of [PatientWorkspaceRepository].
class PatientWorkspaceRepositoryImpl implements PatientWorkspaceRepository {
  /// Creates the repository.
  PatientWorkspaceRepositoryImpl(
      {required PatientWorkspaceRemoteDatasource remote})
      : _remote = remote;

  final PatientWorkspaceRemoteDatasource _remote;

  @override
  Future<List<PatientWorkspace>> getPatientWorkspaces() async {
    try {
      final models = await _remote.fetchPatientWorkspaces();
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> savePatientWorkspace(PatientWorkspace patientWorkspace) async {
    // TODO(data): persist through the remote backend.
  }
}

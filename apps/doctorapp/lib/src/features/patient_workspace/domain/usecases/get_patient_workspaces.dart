import 'package:glcore/glcore.dart';

import '../entities/patient_workspace.dart';
import '../repositories/patient_workspace_repository.dart';

/// Loads the list of PatientWorkspaces.
class GetPatientWorkspaces extends UseCase<List<PatientWorkspace>, NoParams> {
  /// Creates the use case.
  GetPatientWorkspaces(this._repository);

  final PatientWorkspaceRepository _repository;

  @override
  Future<List<PatientWorkspace>> call(NoParams params) =>
      _repository.getPatientWorkspaces();
}

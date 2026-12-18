import 'package:glcore/glcore.dart';

import '../entities/patient_workspace.dart';
import '../repositories/patient_workspace_repository.dart';

/// SavePatientWorkspace use case for a single patientWorkspace.
class SavePatientWorkspace extends UseCase<void, PatientWorkspace> {
  /// Creates the use case.
  SavePatientWorkspace(this._repository);

  final PatientWorkspaceRepository _repository;

  @override
  Future<void> call(PatientWorkspace params) =>
      _repository.savePatientWorkspace(params);
}

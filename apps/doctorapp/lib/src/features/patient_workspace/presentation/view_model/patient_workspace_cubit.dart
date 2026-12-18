import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/patient_workspace.dart';
import '../../domain/repositories/patient_workspace_repository.dart';
import 'patient_workspace_state.dart';

/// View model for the patient_workspace feature.
class PatientWorkspaceCubit extends Cubit<PatientWorkspaceState> {
  /// Creates the cubit.
  PatientWorkspaceCubit({required PatientWorkspaceRepository repository})
      : _repository = repository,
        super(const PatientWorkspaceState());

  final PatientWorkspaceRepository _repository;

  /// Loads the available PatientWorkspaces.
  Future<void> load() async {
    emit(state.copyWith(status: PatientWorkspaceStatus.loading));
    try {
      final items = await _repository.getPatientWorkspaces();
      emit(
          state.copyWith(status: PatientWorkspaceStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: PatientWorkspaceStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// SavePatientWorkspace.
  Future<void> savePatientWorkspace(PatientWorkspace patientWorkspace) async {
    // TODO(patient_workspace): emit progress states and reload after mutation.
    await _repository.savePatientWorkspace(patientWorkspace);
  }
}

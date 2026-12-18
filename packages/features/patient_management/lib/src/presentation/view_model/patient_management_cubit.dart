import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/patient_profile.dart';
import '../../domain/repositories/patient_management_repository.dart';
import 'patient_management_state.dart';

/// View model for the patient_management feature.
///
/// Kept intentionally small: loading and mutating through the repository.
class PatientManagementCubit extends Cubit<PatientManagementState> {
  /// Creates the cubit.
  PatientManagementCubit({required PatientManagementRepository repository})
      : _repository = repository,
        super(const PatientManagementState());

  final PatientManagementRepository _repository;

  /// Loads the available PatientProfiles.
  Future<void> load() async {
    emit(state.copyWith(status: PatientManagementStatus.loading));
    try {
      final items = await _repository.getPatientProfiles();
      emit(state.copyWith(
          status: PatientManagementStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: PatientManagementStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// SavePatientProfile.
  Future<void> savePatientProfile(PatientProfile patientProfile) async {
    // TODO(patient_management): emit progress states and reload after mutation.
    await _repository.savePatientProfile(patientProfile);
  }
}

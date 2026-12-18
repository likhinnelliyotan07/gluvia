import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/patient_summary.dart';
import '../../domain/repositories/patients_repository.dart';
import 'patients_state.dart';

/// View model for the patients feature.
class PatientsCubit extends Cubit<PatientsState> {
  /// Creates the cubit.
  PatientsCubit({required PatientsRepository repository})
      : _repository = repository,
        super(const PatientsState());

  final PatientsRepository _repository;

  /// Loads the available PatientSummaries.
  Future<void> load() async {
    emit(state.copyWith(status: PatientsStatus.loading));
    try {
      final items = await _repository.getPatientSummaries();
      emit(state.copyWith(status: PatientsStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: PatientsStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// EnrollPatient.
  Future<void> enrollPatient(PatientSummary patientSummary) async {
    // TODO(patients): emit progress states and reload after mutation.
    await _repository.enrollPatient(patientSummary);
  }
}

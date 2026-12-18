import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/managed_doctor.dart';
import '../../domain/repositories/doctor_management_repository.dart';
import 'doctor_management_state.dart';

/// View model for the doctor_management feature.
class DoctorManagementCubit extends Cubit<DoctorManagementState> {
  /// Creates the cubit.
  DoctorManagementCubit({required DoctorManagementRepository repository})
      : _repository = repository,
        super(const DoctorManagementState());

  final DoctorManagementRepository _repository;

  /// Loads the available ManagedDoctors.
  Future<void> load() async {
    emit(state.copyWith(status: DoctorManagementStatus.loading));
    try {
      final items = await _repository.getManagedDoctors();
      emit(
          state.copyWith(status: DoctorManagementStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: DoctorManagementStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// UpdateManagedDoctor.
  Future<void> updateManagedDoctor(ManagedDoctor managedDoctor) async {
    // TODO(doctor_management): emit progress states and reload after mutation.
    await _repository.updateManagedDoctor(managedDoctor);
  }
}

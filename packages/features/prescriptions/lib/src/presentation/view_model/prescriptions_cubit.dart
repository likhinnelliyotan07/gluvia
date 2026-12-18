import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/prescription.dart';
import '../../domain/repositories/prescriptions_repository.dart';
import 'prescriptions_state.dart';

/// View model for the prescriptions feature.
///
/// Kept intentionally small: loading and mutating through the repository.
class PrescriptionsCubit extends Cubit<PrescriptionsState> {
  /// Creates the cubit.
  PrescriptionsCubit({required PrescriptionsRepository repository})
      : _repository = repository,
        super(const PrescriptionsState());

  final PrescriptionsRepository _repository;

  /// Loads the available Prescriptions.
  Future<void> load() async {
    emit(state.copyWith(status: PrescriptionsStatus.loading));
    try {
      final items = await _repository.getPrescriptions();
      emit(state.copyWith(status: PrescriptionsStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: PrescriptionsStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// IssuePrescription.
  Future<void> issuePrescription(Prescription prescription) async {
    // TODO(prescriptions): emit progress states and reload after mutation.
    await _repository.issuePrescription(prescription);
  }
}

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/managed_coach.dart';
import '../../domain/repositories/coach_management_repository.dart';
import 'coach_management_state.dart';

/// View model for the coach_management feature.
class CoachManagementCubit extends Cubit<CoachManagementState> {
  /// Creates the cubit.
  CoachManagementCubit({required CoachManagementRepository repository})
      : _repository = repository,
        super(const CoachManagementState());

  final CoachManagementRepository _repository;

  /// Loads the available ManagedCoaches.
  Future<void> load() async {
    emit(state.copyWith(status: CoachManagementStatus.loading));
    try {
      final items = await _repository.getManagedCoaches();
      emit(state.copyWith(status: CoachManagementStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: CoachManagementStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// UpdateManagedCoach.
  Future<void> updateManagedCoach(ManagedCoach managedCoach) async {
    // TODO(coach_management): emit progress states and reload after mutation.
    await _repository.updateManagedCoach(managedCoach);
  }
}

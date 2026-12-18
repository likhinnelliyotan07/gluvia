import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/assignment_record.dart';
import '../../domain/repositories/assignments_repository.dart';
import 'assignments_state.dart';

/// View model for the assignments feature.
class AssignmentsCubit extends Cubit<AssignmentsState> {
  /// Creates the cubit.
  AssignmentsCubit({required AssignmentsRepository repository})
      : _repository = repository,
        super(const AssignmentsState());

  final AssignmentsRepository _repository;

  /// Loads the available AssignmentRecords.
  Future<void> load() async {
    emit(state.copyWith(status: AssignmentsStatus.loading));
    try {
      final items = await _repository.getAssignmentRecords();
      emit(state.copyWith(status: AssignmentsStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: AssignmentsStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// CreateAssignment.
  Future<void> createAssignment(AssignmentRecord assignmentRecord) async {
    // TODO(assignments): emit progress states and reload after mutation.
    await _repository.createAssignment(assignmentRecord);
  }
}

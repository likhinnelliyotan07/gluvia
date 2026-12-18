import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/assessment_record.dart';
import '../../domain/repositories/assessments_repository.dart';
import 'assessments_state.dart';

/// View model for the assessments feature.
class AssessmentsCubit extends Cubit<AssessmentsState> {
  /// Creates the cubit.
  AssessmentsCubit({required AssessmentsRepository repository})
      : _repository = repository,
        super(const AssessmentsState());

  final AssessmentsRepository _repository;

  /// Loads the available AssessmentRecords.
  Future<void> load() async {
    emit(state.copyWith(status: AssessmentsStatus.loading));
    try {
      final items = await _repository.getAssessmentRecords();
      emit(state.copyWith(status: AssessmentsStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: AssessmentsStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// SaveAssessmentRecord.
  Future<void> saveAssessmentRecord(AssessmentRecord assessmentRecord) async {
    // TODO(assessments): emit progress states and reload after mutation.
    await _repository.saveAssessmentRecord(assessmentRecord);
  }
}

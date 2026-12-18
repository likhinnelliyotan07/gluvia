import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/consultation_record.dart';
import '../../domain/repositories/consultations_repository.dart';
import 'consultations_state.dart';

/// View model for the consultations feature.
class ConsultationsCubit extends Cubit<ConsultationsState> {
  /// Creates the cubit.
  ConsultationsCubit({required ConsultationsRepository repository})
      : _repository = repository,
        super(const ConsultationsState());

  final ConsultationsRepository _repository;

  /// Loads the available ConsultationRecords.
  Future<void> load() async {
    emit(state.copyWith(status: ConsultationsStatus.loading));
    try {
      final items = await _repository.getConsultationRecords();
      emit(state.copyWith(status: ConsultationsStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: ConsultationsStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// ScheduleConsultation.
  Future<void> scheduleConsultation(
      ConsultationRecord consultationRecord) async {
    // TODO(consultations): emit progress states and reload after mutation.
    await _repository.scheduleConsultation(consultationRecord);
  }
}

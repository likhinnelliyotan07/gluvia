import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/diagnosis_record.dart';
import '../../domain/repositories/diagnosis_repository.dart';
import 'diagnosis_state.dart';

/// View model for the diagnosis feature.
class DiagnosisCubit extends Cubit<DiagnosisState> {
  /// Creates the cubit.
  DiagnosisCubit({required DiagnosisRepository repository})
      : _repository = repository,
        super(const DiagnosisState());

  final DiagnosisRepository _repository;

  /// Loads the available DiagnosisRecords.
  Future<void> load() async {
    emit(state.copyWith(status: DiagnosisStatus.loading));
    try {
      final items = await _repository.getDiagnosisRecords();
      emit(state.copyWith(status: DiagnosisStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: DiagnosisStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// SaveDiagnosisRecord.
  Future<void> saveDiagnosisRecord(DiagnosisRecord diagnosisRecord) async {
    // TODO(diagnosis): emit progress states and reload after mutation.
    await _repository.saveDiagnosisRecord(diagnosisRecord);
  }
}

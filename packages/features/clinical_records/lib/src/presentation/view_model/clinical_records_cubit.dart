import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/clinical_record.dart';
import '../../domain/repositories/clinical_records_repository.dart';
import 'clinical_records_state.dart';

/// View model for the clinical_records feature.
///
/// Kept intentionally small: loading and mutating through the repository.
class ClinicalRecordsCubit extends Cubit<ClinicalRecordsState> {
  /// Creates the cubit.
  ClinicalRecordsCubit({required ClinicalRecordsRepository repository})
      : _repository = repository,
        super(const ClinicalRecordsState());

  final ClinicalRecordsRepository _repository;

  /// Loads the available ClinicalRecords.
  Future<void> load() async {
    emit(state.copyWith(status: ClinicalRecordsStatus.loading));
    try {
      final items = await _repository.getClinicalRecords();
      emit(state.copyWith(status: ClinicalRecordsStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: ClinicalRecordsStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// SaveClinicalRecord.
  Future<void> saveClinicalRecord(ClinicalRecord clinicalRecord) async {
    // TODO(clinical_records): emit progress states and reload after mutation.
    await _repository.saveClinicalRecord(clinicalRecord);
  }
}

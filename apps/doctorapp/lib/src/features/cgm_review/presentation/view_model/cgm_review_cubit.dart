import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/cgm_review_report.dart';
import '../../domain/repositories/cgm_review_repository.dart';
import 'cgm_review_state.dart';

/// View model for the cgm_review feature.
class CgmReviewCubit extends Cubit<CgmReviewState> {
  /// Creates the cubit.
  CgmReviewCubit({required CgmReviewRepository repository})
      : _repository = repository,
        super(const CgmReviewState());

  final CgmReviewRepository _repository;

  /// Loads the available CgmReviewReports.
  Future<void> load() async {
    emit(state.copyWith(status: CgmReviewStatus.loading));
    try {
      final items = await _repository.getCgmReviewReports();
      emit(state.copyWith(status: CgmReviewStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: CgmReviewStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// SaveCgmReviewReport.
  Future<void> saveCgmReviewReport(CgmReviewReport cgmReviewReport) async {
    // TODO(cgm_review): emit progress states and reload after mutation.
    await _repository.saveCgmReviewReport(cgmReviewReport);
  }
}

import 'package:glcore/glcore.dart';

import '../entities/cgm_review_report.dart';
import '../repositories/cgm_review_repository.dart';

/// SaveCgmReviewReport use case for a single cgmReviewReport.
class SaveCgmReviewReport extends UseCase<void, CgmReviewReport> {
  /// Creates the use case.
  SaveCgmReviewReport(this._repository);

  final CgmReviewRepository _repository;

  @override
  Future<void> call(CgmReviewReport params) =>
      _repository.saveCgmReviewReport(params);
}

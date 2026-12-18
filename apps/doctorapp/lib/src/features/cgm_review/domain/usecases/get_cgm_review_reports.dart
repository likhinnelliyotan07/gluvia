import 'package:glcore/glcore.dart';

import '../entities/cgm_review_report.dart';
import '../repositories/cgm_review_repository.dart';

/// Loads the list of CgmReviewReports.
class GetCgmReviewReports extends UseCase<List<CgmReviewReport>, NoParams> {
  /// Creates the use case.
  GetCgmReviewReports(this._repository);

  final CgmReviewRepository _repository;

  @override
  Future<List<CgmReviewReport>> call(NoParams params) =>
      _repository.getCgmReviewReports();
}

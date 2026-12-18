import '../entities/cgm_review_report.dart';

/// Contract for the cgm_review repository.
abstract class CgmReviewRepository {
  /// Loads the available CgmReviewReports.
  Future<List<CgmReviewReport>> getCgmReviewReports();

  /// SaveCgmReviewReport.
  Future<void> saveCgmReviewReport(CgmReviewReport cgmReviewReport);
}

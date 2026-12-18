import '../models/cgm_review_report_model.dart';

/// Remote data source contract for the cgm_review feature.
abstract class CgmReviewRemoteDatasource {
  /// Fetches the remote list of CgmReviewReports.
  Future<List<CgmReviewReportModel>> fetchCgmReviewReports();
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class CgmReviewRemoteDatasourceImpl implements CgmReviewRemoteDatasource {
  /// Creates the datasource.
  const CgmReviewRemoteDatasourceImpl();

  @override
  Future<List<CgmReviewReportModel>> fetchCgmReviewReports() async {
    // TODO(data): fetch from the remote backend.
    return const <CgmReviewReportModel>[];
  }
}

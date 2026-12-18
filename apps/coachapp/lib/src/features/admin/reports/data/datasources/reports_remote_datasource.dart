import '../models/platform_report_model.dart';

/// Remote data source contract for the reports feature.
abstract class ReportsRemoteDatasource {
  /// Fetches the remote list of PlatformReports.
  Future<List<PlatformReportModel>> fetchPlatformReports();
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class ReportsRemoteDatasourceImpl implements ReportsRemoteDatasource {
  /// Creates the datasource.
  const ReportsRemoteDatasourceImpl();

  @override
  Future<List<PlatformReportModel>> fetchPlatformReports() async {
    // TODO(data): fetch from the remote backend.
    return const <PlatformReportModel>[];
  }
}

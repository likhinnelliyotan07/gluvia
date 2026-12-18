import '../models/health_report_model.dart';

/// Remote data source contract for the reports feature.
abstract class ReportsRemoteDatasource {
  /// Fetches the remote list of Reports.
  Future<List<HealthReportModel>> fetchReports();

  /// ExportReport remotely.
  Future<void> exportReport(HealthReportModel model);
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class ReportsRemoteDatasourceImpl implements ReportsRemoteDatasource {
  /// Creates the datasource.
  const ReportsRemoteDatasourceImpl();

  @override
  Future<List<HealthReportModel>> fetchReports() async {
    // TODO(data): fetch from the remote backend.
    return const <HealthReportModel>[];
  }

  @override
  Future<void> exportReport(HealthReportModel model) async {
    // TODO(data): persist to the remote backend.
  }
}

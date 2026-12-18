import '../entities/health_report.dart';

/// Contract for the reports repository.
abstract class ReportsRepository {
  /// Loads the available Reports.
  Future<List<HealthReport>> getReports();

  /// ExportReport.
  Future<void> exportReport(HealthReport healthReport);
}

import '../entities/platform_report.dart';

/// Contract for the reports repository.
abstract class ReportsRepository {
  /// Loads the available PlatformReports.
  Future<List<PlatformReport>> getPlatformReports();

  /// ExportPlatformReport.
  Future<void> exportPlatformReport(PlatformReport platformReport);
}

import 'package:glcore/glcore.dart';

import '../entities/platform_report.dart';
import '../repositories/reports_repository.dart';

/// ExportPlatformReport use case for a single platformReport.
class ExportPlatformReport extends UseCase<void, PlatformReport> {
  /// Creates the use case.
  ExportPlatformReport(this._repository);

  final ReportsRepository _repository;

  @override
  Future<void> call(PlatformReport params) =>
      _repository.exportPlatformReport(params);
}

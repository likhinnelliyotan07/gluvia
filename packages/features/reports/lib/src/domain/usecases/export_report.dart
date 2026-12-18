import 'package:glcore/glcore.dart';

import '../entities/health_report.dart';
import '../repositories/reports_repository.dart';

/// ExportReport.
class ExportReport extends UseCase<void, HealthReport> {
  /// Creates the use case.
  ExportReport(this._repository);

  final ReportsRepository _repository;

  @override
  Future<void> call(HealthReport params) => _repository.exportReport(params);
}

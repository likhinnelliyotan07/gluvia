import 'package:glcore/glcore.dart';

import '../entities/health_report.dart';
import '../repositories/reports_repository.dart';

/// Loads the list of Reports.
class GetReports extends UseCase<List<HealthReport>, NoParams> {
  /// Creates the use case.
  GetReports(this._repository);

  final ReportsRepository _repository;

  @override
  Future<List<HealthReport>> call(NoParams params) => _repository.getReports();
}

import 'package:glcore/glcore.dart';

import '../entities/platform_report.dart';
import '../repositories/reports_repository.dart';

/// Loads the list of PlatformReports.
class GetPlatformReports extends UseCase<List<PlatformReport>, NoParams> {
  /// Creates the use case.
  GetPlatformReports(this._repository);

  final ReportsRepository _repository;

  @override
  Future<List<PlatformReport>> call(NoParams params) =>
      _repository.getPlatformReports();
}

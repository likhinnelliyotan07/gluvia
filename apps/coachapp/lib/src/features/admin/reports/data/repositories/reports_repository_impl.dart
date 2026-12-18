import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/platform_report.dart';
import '../../domain/repositories/reports_repository.dart';
import '../datasources/reports_remote_datasource.dart';

/// Implementation of [ReportsRepository].
class ReportsRepositoryImpl implements ReportsRepository {
  /// Creates the repository.
  ReportsRepositoryImpl({required ReportsRemoteDatasource remote})
      : _remote = remote;

  final ReportsRemoteDatasource _remote;

  @override
  Future<List<PlatformReport>> getPlatformReports() async {
    try {
      final models = await _remote.fetchPlatformReports();
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> exportPlatformReport(PlatformReport platformReport) async {
    // TODO(data): persist through the remote backend.
  }
}

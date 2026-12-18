import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/cgm_review_report.dart';
import '../../domain/repositories/cgm_review_repository.dart';
import '../datasources/cgm_review_remote_datasource.dart';

/// Implementation of [CgmReviewRepository].
class CgmReviewRepositoryImpl implements CgmReviewRepository {
  /// Creates the repository.
  CgmReviewRepositoryImpl({required CgmReviewRemoteDatasource remote})
      : _remote = remote;

  final CgmReviewRemoteDatasource _remote;

  @override
  Future<List<CgmReviewReport>> getCgmReviewReports() async {
    try {
      final models = await _remote.fetchCgmReviewReports();
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> saveCgmReviewReport(CgmReviewReport cgmReviewReport) async {
    // TODO(data): persist through the remote backend.
  }
}

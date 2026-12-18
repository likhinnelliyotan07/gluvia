import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/activity_summary.dart';
import '../../domain/repositories/activity_tracking_repository.dart';
import '../datasources/activity_tracking_remote_datasource.dart';

/// Implementation of [ActivityTrackingRepository].
class ActivityTrackingRepositoryImpl implements ActivityTrackingRepository {
  /// Creates the repository.
  ActivityTrackingRepositoryImpl(
      {required ActivityTrackingRemoteDatasource remote})
      : _remote = remote;

  final ActivityTrackingRemoteDatasource _remote;

  @override
  Future<List<ActivitySummary>> getActivitySummaries() async {
    try {
      final models = await _remote.fetchActivitySummaries();
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> saveActivitySummary(ActivitySummary activitySummary) async {
    // TODO(data): persist through the remote backend.
  }
}

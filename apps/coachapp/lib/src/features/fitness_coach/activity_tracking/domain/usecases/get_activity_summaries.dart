import 'package:glcore/glcore.dart';

import '../entities/activity_summary.dart';
import '../repositories/activity_tracking_repository.dart';

/// Loads the list of ActivitySummaries.
class GetActivitySummaries extends UseCase<List<ActivitySummary>, NoParams> {
  /// Creates the use case.
  GetActivitySummaries(this._repository);

  final ActivityTrackingRepository _repository;

  @override
  Future<List<ActivitySummary>> call(NoParams params) =>
      _repository.getActivitySummaries();
}

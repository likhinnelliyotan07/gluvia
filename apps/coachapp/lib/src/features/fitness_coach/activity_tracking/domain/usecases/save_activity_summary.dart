import 'package:glcore/glcore.dart';

import '../entities/activity_summary.dart';
import '../repositories/activity_tracking_repository.dart';

/// SaveActivitySummary use case for a single activitySummary.
class SaveActivitySummary extends UseCase<void, ActivitySummary> {
  /// Creates the use case.
  SaveActivitySummary(this._repository);

  final ActivityTrackingRepository _repository;

  @override
  Future<void> call(ActivitySummary params) =>
      _repository.saveActivitySummary(params);
}

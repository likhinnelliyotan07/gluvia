import '../entities/activity_summary.dart';

/// Contract for the activity_tracking repository.
abstract class ActivityTrackingRepository {
  /// Loads the available ActivitySummaries.
  Future<List<ActivitySummary>> getActivitySummaries();

  /// SaveActivitySummary.
  Future<void> saveActivitySummary(ActivitySummary activitySummary);
}

import '../models/activity_summary_model.dart';

/// Remote data source contract for the activity_tracking feature.
abstract class ActivityTrackingRemoteDatasource {
  /// Fetches the remote list of ActivitySummaries.
  Future<List<ActivitySummaryModel>> fetchActivitySummaries();
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class ActivityTrackingRemoteDatasourceImpl
    implements ActivityTrackingRemoteDatasource {
  /// Creates the datasource.
  const ActivityTrackingRemoteDatasourceImpl();

  @override
  Future<List<ActivitySummaryModel>> fetchActivitySummaries() async {
    // TODO(data): fetch from the remote backend.
    return const <ActivitySummaryModel>[];
  }
}

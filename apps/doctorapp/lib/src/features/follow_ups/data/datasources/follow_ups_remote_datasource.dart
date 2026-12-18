import '../models/follow_up_task_model.dart';

/// Remote data source contract for the follow_ups feature.
abstract class FollowUpsRemoteDatasource {
  /// Fetches the remote list of FollowUpTasks.
  Future<List<FollowUpTaskModel>> fetchFollowUpTasks();
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class FollowUpsRemoteDatasourceImpl implements FollowUpsRemoteDatasource {
  /// Creates the datasource.
  const FollowUpsRemoteDatasourceImpl();

  @override
  Future<List<FollowUpTaskModel>> fetchFollowUpTasks() async {
    // TODO(data): fetch from the remote backend.
    return const <FollowUpTaskModel>[];
  }
}

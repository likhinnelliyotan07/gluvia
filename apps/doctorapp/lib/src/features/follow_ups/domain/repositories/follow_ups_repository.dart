import '../entities/follow_up_task.dart';

/// Contract for the follow_ups repository.
abstract class FollowUpsRepository {
  /// Loads the available FollowUpTasks.
  Future<List<FollowUpTask>> getFollowUpTasks();

  /// CompleteFollowUpTask.
  Future<void> completeFollowUpTask(FollowUpTask followUpTask);
}

import 'package:glcore/glcore.dart';

import '../entities/follow_up_task.dart';
import '../repositories/follow_ups_repository.dart';

/// Loads the list of FollowUpTasks.
class GetFollowUpTasks extends UseCase<List<FollowUpTask>, NoParams> {
  /// Creates the use case.
  GetFollowUpTasks(this._repository);

  final FollowUpsRepository _repository;

  @override
  Future<List<FollowUpTask>> call(NoParams params) =>
      _repository.getFollowUpTasks();
}

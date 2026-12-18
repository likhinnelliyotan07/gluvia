import 'package:glcore/glcore.dart';

import '../entities/follow_up_task.dart';
import '../repositories/follow_ups_repository.dart';

/// CompleteFollowUpTask use case for a single followUpTask.
class CompleteFollowUpTask extends UseCase<void, FollowUpTask> {
  /// Creates the use case.
  CompleteFollowUpTask(this._repository);

  final FollowUpsRepository _repository;

  @override
  Future<void> call(FollowUpTask params) =>
      _repository.completeFollowUpTask(params);
}

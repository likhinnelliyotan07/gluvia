import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/follow_up_task.dart';
import '../../domain/repositories/follow_ups_repository.dart';
import 'follow_ups_state.dart';

/// View model for the follow_ups feature.
class FollowUpsCubit extends Cubit<FollowUpsState> {
  /// Creates the cubit.
  FollowUpsCubit({required FollowUpsRepository repository})
      : _repository = repository,
        super(const FollowUpsState());

  final FollowUpsRepository _repository;

  /// Loads the available FollowUpTasks.
  Future<void> load() async {
    emit(state.copyWith(status: FollowUpsStatus.loading));
    try {
      final items = await _repository.getFollowUpTasks();
      emit(state.copyWith(status: FollowUpsStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: FollowUpsStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// CompleteFollowUpTask.
  Future<void> completeFollowUpTask(FollowUpTask followUpTask) async {
    // TODO(follow_ups): emit progress states and reload after mutation.
    await _repository.completeFollowUpTask(followUpTask);
  }
}

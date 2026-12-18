import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/activity_summary.dart';
import '../../domain/repositories/activity_tracking_repository.dart';
import 'activity_tracking_state.dart';

/// View model for the activity_tracking feature.
class ActivityTrackingCubit extends Cubit<ActivityTrackingState> {
  /// Creates the cubit.
  ActivityTrackingCubit({required ActivityTrackingRepository repository})
      : _repository = repository,
        super(const ActivityTrackingState());

  final ActivityTrackingRepository _repository;

  /// Loads the available ActivitySummaries.
  Future<void> load() async {
    emit(state.copyWith(status: ActivityTrackingStatus.loading));
    try {
      final items = await _repository.getActivitySummaries();
      emit(
          state.copyWith(status: ActivityTrackingStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: ActivityTrackingStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// SaveActivitySummary.
  Future<void> saveActivitySummary(ActivitySummary activitySummary) async {
    // TODO(activity_tracking): emit progress states and reload after mutation.
    await _repository.saveActivitySummary(activitySummary);
  }
}

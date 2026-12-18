import 'package:glcore/glcore.dart';

/// Placeholder entity for the workout_plans feature.
///
/// TODO(workout_plans): replace the sample fields with production domain
/// models once the backend schema is defined.
class WorkoutPlan extends BaseEntity {
  /// Creates a workoutPlan.
  const WorkoutPlan({
    required super.id,
    required super.createdAt,
    required super.updatedAt,
    required this.title,
    this.description,
  });

  /// Sample display field.
  final String title;

  /// Sample detail field.
  final String? description;

  @override
  List<Object?> get props => [...super.props, title, description];
}

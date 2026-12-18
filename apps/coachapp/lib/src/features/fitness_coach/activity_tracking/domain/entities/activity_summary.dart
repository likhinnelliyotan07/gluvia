import 'package:glcore/glcore.dart';

/// Placeholder entity for the fitness_coach/activity_tracking feature.
///
/// TODO(activity_tracking): replace the sample fields with production domain
/// models once the backend schema is defined.
class ActivitySummary extends BaseEntity {
  /// Creates a activitySummary.
  const ActivitySummary({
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

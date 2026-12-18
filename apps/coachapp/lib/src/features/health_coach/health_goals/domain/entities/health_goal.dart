import 'package:glcore/glcore.dart';

/// Placeholder entity for the health_coach/health_goals feature.
///
/// TODO(health_goals): replace the sample fields with production domain
/// models once the backend schema is defined.
class HealthGoal extends BaseEntity {
  /// Creates a healthGoal.
  const HealthGoal({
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

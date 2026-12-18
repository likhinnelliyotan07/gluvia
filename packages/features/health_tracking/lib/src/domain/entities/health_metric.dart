import 'package:glcore/glcore.dart';

/// Placeholder entity for the health_tracking feature.
///
/// TODO(health_tracking): replace the sample fields with production domain
/// models once the backend schema is defined.
class HealthMetric extends BaseEntity {
  /// Creates a healthMetric.
  const HealthMetric({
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

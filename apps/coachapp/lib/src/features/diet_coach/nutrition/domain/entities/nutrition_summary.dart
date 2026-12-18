import 'package:glcore/glcore.dart';

/// Placeholder entity for the diet_coach/nutrition feature.
///
/// TODO(nutrition): replace the sample fields with production domain
/// models once the backend schema is defined.
class NutritionSummary extends BaseEntity {
  /// Creates a nutritionSummary.
  const NutritionSummary({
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

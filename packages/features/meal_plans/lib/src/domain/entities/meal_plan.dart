import 'package:glcore/glcore.dart';

/// Placeholder entity for the meal_plans feature.
///
/// TODO(meal_plans): replace the sample fields with production domain
/// models once the backend schema is defined.
class MealPlan extends BaseEntity {
  /// Creates a mealPlan.
  const MealPlan({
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

import 'package:glcore/glcore.dart';

/// Placeholder entity for the diet_coach/food_diary feature.
///
/// TODO(food_diary): replace the sample fields with production domain
/// models once the backend schema is defined.
class FoodDiaryEntry extends BaseEntity {
  /// Creates a foodDiaryEntry.
  const FoodDiaryEntry({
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

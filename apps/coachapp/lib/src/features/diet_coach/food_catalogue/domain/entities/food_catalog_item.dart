import 'package:glcore/glcore.dart';

/// Placeholder entity for the diet_coach/food_catalogue feature.
///
/// TODO(food_catalogue): replace the sample fields with production domain
/// models once the backend schema is defined.
class FoodCatalogItem extends BaseEntity {
  /// Creates a foodCatalogItem.
  const FoodCatalogItem({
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

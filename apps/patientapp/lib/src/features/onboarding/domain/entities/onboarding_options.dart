import 'package:equatable/equatable.dart';

/// A selectable allergen loaded from the backend catalog.
class AllergenOption extends Equatable {
  /// Creates the option.
  const AllergenOption({required this.key, required this.displayName});

  /// Stable catalog key.
  final String key;

  /// Human-readable label.
  final String displayName;

  @override
  List<Object?> get props => [key, displayName];
}

/// A selectable medical condition loaded from the backend catalog.
class ConditionOption extends Equatable {
  /// Creates the option.
  const ConditionOption({
    required this.key,
    required this.displayName,
    this.category,
  });

  /// Stable catalog key.
  final String key;

  /// Human-readable label.
  final String displayName;

  /// Optional clinical category for grouping.
  final String? category;

  @override
  List<Object?> get props => [key, displayName, category];
}

/// A selectable diet type loaded from the backend catalog.
class DietTypeOption extends Equatable {
  /// Creates the option.
  const DietTypeOption({
    required this.key,
    required this.displayName,
    this.description,
    required this.icon,
  });

  /// Stable catalog key.
  final String key;

  /// Human-readable label.
  final String displayName;

  /// Optional short description.
  final String? description;

  /// Stable icon name mapped to an icon in the presentation layer.
  final String icon;

  @override
  List<Object?> get props => [key, displayName, description, icon];
}

/// All option catalogs the onboarding flow selects from.
class OnboardingOptions extends Equatable {
  /// Creates the options bundle.
  const OnboardingOptions({
    required this.allergens,
    required this.conditions,
    required this.dietTypes,
  });

  /// Selectable allergens.
  final List<AllergenOption> allergens;

  /// Selectable medical conditions.
  final List<ConditionOption> conditions;

  /// Selectable diet types.
  final List<DietTypeOption> dietTypes;

  /// Empty placeholder used before the catalogs load.
  static const OnboardingOptions empty = OnboardingOptions(
    allergens: <AllergenOption>[],
    conditions: <ConditionOption>[],
    dietTypes: <DietTypeOption>[],
  );

  @override
  List<Object?> get props => [allergens, conditions, dietTypes];
}

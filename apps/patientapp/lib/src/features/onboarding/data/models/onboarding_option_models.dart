import 'package:glcore/glcore.dart';

import '../../domain/entities/onboarding_options.dart';

/// Data model for [AllergenOption].
class AllergenOptionModel extends BaseModel<AllergenOption> {
  /// Creates the model.
  const AllergenOptionModel({
    required this.key,
    required this.displayName,
    required this.displayOrder,
  });

  /// Deserializes from JSON.
  factory AllergenOptionModel.fromJson(Map<String, dynamic> json) =>
      AllergenOptionModel(
        key: json['key'] as String,
        displayName: json['display_name'] as String,
        displayOrder: (json['display_order'] as num?)?.toInt() ?? 0,
      );

  /// Stable catalog key.
  final String key;

  /// Human-readable label.
  final String displayName;

  /// Sort order.
  final int displayOrder;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
        'key': key,
        'display_name': displayName,
        'display_order': displayOrder,
      };

  @override
  AllergenOption toEntity() =>
      AllergenOption(key: key, displayName: displayName);

  @override
  List<Object?> get props => [key, displayName, displayOrder];
}

/// Data model for [ConditionOption].
class ConditionOptionModel extends BaseModel<ConditionOption> {
  /// Creates the model.
  const ConditionOptionModel({
    required this.key,
    required this.displayName,
    this.category,
    required this.displayOrder,
  });

  /// Deserializes from JSON.
  factory ConditionOptionModel.fromJson(Map<String, dynamic> json) =>
      ConditionOptionModel(
        key: json['key'] as String,
        displayName: json['display_name'] as String,
        category: json['category'] as String?,
        displayOrder: (json['display_order'] as num?)?.toInt() ?? 0,
      );

  /// Stable catalog key.
  final String key;

  /// Human-readable label.
  final String displayName;

  /// Optional clinical category.
  final String? category;

  /// Sort order.
  final int displayOrder;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
        'key': key,
        'display_name': displayName,
        'category': category,
        'display_order': displayOrder,
      };

  @override
  ConditionOption toEntity() =>
      ConditionOption(key: key, displayName: displayName, category: category);

  @override
  List<Object?> get props => [key, displayName, category, displayOrder];
}

/// Data model for [DietTypeOption].
class DietTypeOptionModel extends BaseModel<DietTypeOption> {
  /// Creates the model.
  const DietTypeOptionModel({
    required this.key,
    required this.displayName,
    this.description,
    required this.icon,
    required this.displayOrder,
  });

  /// Deserializes from JSON.
  factory DietTypeOptionModel.fromJson(Map<String, dynamic> json) =>
      DietTypeOptionModel(
        key: json['key'] as String,
        displayName: json['display_name'] as String,
        description: json['description'] as String?,
        icon: json['icon'] as String,
        displayOrder: (json['display_order'] as num?)?.toInt() ?? 0,
      );

  /// Stable catalog key.
  final String key;

  /// Human-readable label.
  final String displayName;

  /// Optional short description.
  final String? description;

  /// Stable icon name.
  final String icon;

  /// Sort order.
  final int displayOrder;

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
        'key': key,
        'display_name': displayName,
        'description': description,
        'icon': icon,
        'display_order': displayOrder,
      };

  @override
  DietTypeOption toEntity() => DietTypeOption(
        key: key,
        displayName: displayName,
        description: description,
        icon: icon,
      );

  @override
  List<Object?> get props => [
        key,
        displayName,
        description,
        icon,
        displayOrder,
      ];
}

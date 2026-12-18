import 'package:glcore/glcore.dart';

import '../../domain/entities/health_metric.dart';

/// Data model for [HealthMetric].
class HealthMetricModel extends BaseModel<HealthMetric> {
  /// Creates the model.
  const HealthMetricModel({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.title,
    this.description,
  });

  /// Deserializes from JSON.
  factory HealthMetricModel.fromJson(Map<String, dynamic> json) =>
      HealthMetricModel(
        id: json['id'] as String,
        createdAt: DateTime.parse(json['created_at'] as String),
        updatedAt: DateTime.parse(json['updated_at'] as String),
        title: json['title'] as String,
        description: json['description'] as String?,
      );

  /// Wraps the domain entity for persistence.
  factory HealthMetricModel.fromEntity(HealthMetric entity) =>
      HealthMetricModel(
        id: entity.id,
        createdAt: entity.createdAt,
        updatedAt: entity.updatedAt,
        title: entity.title,
        description: entity.description,
      );

  /// Unique identifier.
  final String id;

  /// Creation timestamp.
  final DateTime createdAt;

  /// Last update timestamp.
  final DateTime updatedAt;

  /// Sample display field.
  final String title;

  /// Sample detail field.
  final String? description;

  @override
  HealthMetric toEntity() => HealthMetric(
        id: id,
        createdAt: createdAt,
        updatedAt: updatedAt,
        title: title,
        description: description,
      );

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'created_at': createdAt.toIso8601String(),
        'updated_at': updatedAt.toIso8601String(),
        'title': title,
        'description': description,
      };

  @override
  List<Object?> get props => [id, createdAt, updatedAt, title, description];
}

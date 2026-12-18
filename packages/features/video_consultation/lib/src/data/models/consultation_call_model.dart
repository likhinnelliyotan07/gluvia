import 'package:glcore/glcore.dart';

import '../../domain/entities/consultation_call.dart';

/// Data model for [ConsultationCall].
class ConsultationCallModel extends BaseModel<ConsultationCall> {
  /// Creates the model.
  const ConsultationCallModel({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.title,
    this.description,
  });

  /// Deserializes from JSON.
  factory ConsultationCallModel.fromJson(Map<String, dynamic> json) =>
      ConsultationCallModel(
        id: json['id'] as String,
        createdAt: DateTime.parse(json['created_at'] as String),
        updatedAt: DateTime.parse(json['updated_at'] as String),
        title: json['title'] as String,
        description: json['description'] as String?,
      );

  /// Wraps the domain entity for persistence.
  factory ConsultationCallModel.fromEntity(ConsultationCall entity) =>
      ConsultationCallModel(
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
  ConsultationCall toEntity() => ConsultationCall(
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

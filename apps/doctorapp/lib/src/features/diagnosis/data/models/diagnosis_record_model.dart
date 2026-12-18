import 'package:glcore/glcore.dart';

import '../../domain/entities/diagnosis_record.dart';

/// Data model for [DiagnosisRecord].
class DiagnosisRecordModel extends BaseModel<DiagnosisRecord> {
  /// Creates the model.
  const DiagnosisRecordModel({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.title,
    this.description,
  });

  /// Deserializes from JSON.
  factory DiagnosisRecordModel.fromJson(Map<String, dynamic> json) =>
      DiagnosisRecordModel(
        id: json['id'] as String,
        createdAt: DateTime.parse(json['created_at'] as String),
        updatedAt: DateTime.parse(json['updated_at'] as String),
        title: json['title'] as String,
        description: json['description'] as String?,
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
  DiagnosisRecord toEntity() => DiagnosisRecord(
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

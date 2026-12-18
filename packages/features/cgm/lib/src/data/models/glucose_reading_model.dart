import 'package:glcore/glcore.dart';

import '../../domain/entities/glucose_reading.dart';

/// Data model for [GlucoseReading].
class GlucoseReadingModel extends BaseModel<GlucoseReading> {
  /// Creates the model.
  const GlucoseReadingModel({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.valueMgDl,
    required this.recordedAt,
    required this.deviceId,
  });

  /// Deserializes from JSON.
  factory GlucoseReadingModel.fromJson(Map<String, dynamic> json) =>
      GlucoseReadingModel(
        id: json['id'] as String,
        createdAt: DateTime.parse(json['created_at'] as String),
        updatedAt: DateTime.parse(json['updated_at'] as String),
        valueMgDl: (json['value_mg_dl'] as num).toDouble(),
        recordedAt: DateTime.parse(json['recorded_at'] as String),
        deviceId: json['device_id'] as String,
      );

  /// Unique identifier.
  final String id;

  /// Creation timestamp.
  final DateTime createdAt;

  /// Last update timestamp.
  final DateTime updatedAt;

  /// Measured glucose value (mg/dL).
  final double valueMgDl;

  /// When the sensor recorded the value.
  final DateTime recordedAt;

  /// Source device identifier.
  final String deviceId;

  @override
  GlucoseReading toEntity() => GlucoseReading(
        id: id,
        createdAt: createdAt,
        updatedAt: updatedAt,
        valueMgDl: valueMgDl,
        recordedAt: recordedAt,
        deviceId: deviceId,
      );

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'created_at': createdAt.toIso8601String(),
        'updated_at': updatedAt.toIso8601String(),
        'value_mg_dl': valueMgDl,
        'recorded_at': recordedAt.toIso8601String(),
        'device_id': deviceId,
      };

  @override
  List<Object?> get props =>
      [id, createdAt, updatedAt, valueMgDl, recordedAt, deviceId];
}

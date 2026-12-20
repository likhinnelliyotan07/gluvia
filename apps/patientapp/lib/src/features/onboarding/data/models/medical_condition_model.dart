import 'package:glcore/glcore.dart';

import '../../domain/entities/medical_condition.dart';

/// Data model for [MedicalCondition].
class MedicalConditionModel extends BaseModel<MedicalCondition> {
  /// Creates the model.
  const MedicalConditionModel({
    required this.conditionName,
    this.status = ConditionStatus.active,
    this.diagnosedDate,
    this.notes,
  });

  /// Wraps [condition] as a model.
  factory MedicalConditionModel.fromEntity(MedicalCondition condition) =>
      MedicalConditionModel(
        conditionName: condition.conditionName,
        status: condition.status,
        diagnosedDate: condition.diagnosedDate,
        notes: condition.notes,
      );

  /// Deserializes from JSON.
  factory MedicalConditionModel.fromJson(Map<String, dynamic> json) =>
      MedicalConditionModel(
        conditionName: json['condition_name'] as String,
        status: ConditionStatus.fromWireName(json['status'] as String?),
        diagnosedDate: json['diagnosed_date'] == null
            ? null
            : DateTime.parse(json['diagnosed_date'] as String),
        notes: _trimOrNull(json['notes']),
      );

  /// Name of the condition.
  final String conditionName;

  /// Current status.
  final ConditionStatus status;

  /// When the condition was diagnosed.
  final DateTime? diagnosedDate;

  /// Optional notes.
  final String? notes;

  static String? _trimOrNull(Object? value) {
    if (value is! String) {
      return null;
    }
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  /// Serializes to a `medical_conditions` row owned by [patientId].
  Map<String, dynamic> toRowJson(String patientId) => <String, dynamic>{
        'patient_id': patientId,
        'condition_name': conditionName.trim(),
        'status': status.wireName,
        'diagnosed_date': diagnosedDate?.toIso8601String().split('T').first,
        'notes': _trimOrNull(notes),
      };

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
        'condition_name': conditionName,
        'status': status.wireName,
        'diagnosed_date': diagnosedDate?.toIso8601String(),
        'notes': _trimOrNull(notes),
      };

  @override
  MedicalCondition toEntity() => MedicalCondition(
        conditionName: conditionName,
        status: status,
        diagnosedDate: diagnosedDate,
        notes: notes,
      );

  @override
  List<Object?> get props => [conditionName, status, diagnosedDate, notes];
}

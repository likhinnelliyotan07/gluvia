import 'package:glcore/glcore.dart';

import '../../domain/entities/diet_preference.dart';

/// Data model for [DietPreference].
class DietPreferenceModel extends BaseModel<DietPreference> {
  /// Creates the model.
  const DietPreferenceModel({required this.dietType, this.notes});

  /// Wraps [preference] as a model.
  factory DietPreferenceModel.fromEntity(DietPreference preference) =>
      DietPreferenceModel(
        dietType: preference.dietType,
        notes: preference.notes,
      );

  /// Deserializes from JSON.
  factory DietPreferenceModel.fromJson(Map<String, dynamic> json) =>
      DietPreferenceModel(
        dietType: json['diet_type'] as String,
        notes: _trimOrNull(json['notes']),
      );

  /// Preferred diet type (option catalog key).
  final String dietType;

  /// Optional notes.
  final String? notes;

  static String? _trimOrNull(Object? value) {
    if (value is! String) {
      return null;
    }
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  /// Serializes to a `diet_preferences` row owned by [patientId].
  Map<String, dynamic> toRowJson(String patientId) => <String, dynamic>{
        'patient_id': patientId,
        'diet_type': dietType,
        'notes': _trimOrNull(notes),
      };

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
        'diet_type': dietType,
        'notes': _trimOrNull(notes),
      };

  @override
  DietPreference toEntity() => DietPreference(dietType: dietType, notes: notes);

  @override
  List<Object?> get props => [dietType, notes];
}

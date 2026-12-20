import 'package:glcore/glcore.dart';

import '../../domain/entities/allergy.dart';

/// Data model for [Allergy].
class AllergyModel extends BaseModel<Allergy> {
  /// Creates the model.
  const AllergyModel({
    required this.allergen,
    this.severity = AllergySeverity.mild,
    this.notes,
  });

  /// Wraps [allergy] as a model.
  factory AllergyModel.fromEntity(Allergy allergy) => AllergyModel(
        allergen: allergy.allergen,
        severity: allergy.severity,
        notes: allergy.notes,
      );

  /// Deserializes from JSON.
  factory AllergyModel.fromJson(Map<String, dynamic> json) => AllergyModel(
        allergen: json['allergen'] as String,
        severity: AllergySeverity.fromWireName(json['severity'] as String?),
        notes: _trimOrNull(json['notes']),
      );

  /// What the patient is allergic to.
  final String allergen;

  /// Reaction severity.
  final AllergySeverity severity;

  /// Optional notes.
  final String? notes;

  static String? _trimOrNull(Object? value) {
    if (value is! String) {
      return null;
    }
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  /// Serializes to an `allergies` row owned by [patientId].
  Map<String, dynamic> toRowJson(String patientId) => <String, dynamic>{
        'patient_id': patientId,
        'allergen': allergen.trim(),
        'severity': severity.wireName,
        'notes': _trimOrNull(notes),
      };

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
        'allergen': allergen,
        'severity': severity.wireName,
        'notes': _trimOrNull(notes),
      };

  @override
  Allergy toEntity() => Allergy(
        allergen: allergen,
        severity: severity,
        notes: notes,
      );

  @override
  List<Object?> get props => [allergen, severity, notes];
}

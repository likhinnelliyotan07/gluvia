import 'package:equatable/equatable.dart';

/// Severity of an allergy.
enum AllergySeverity {
  /// No reaction.
  none('none'),

  /// Mild reaction.
  mild('mild'),

  /// Moderate reaction.
  moderate('moderate'),

  /// Severe reaction.
  severe('severe');

  const AllergySeverity(this.wireName);

  /// Stable name used on the wire / in storage.
  final String wireName;

  /// Resolves a [wireName] to a severity.
  static AllergySeverity fromWireName(String? name) =>
      AllergySeverity.values
          .where((severity) => severity.wireName == name)
          .firstOrNull ??
      AllergySeverity.mild;
}

/// An allergy recorded during onboarding.
class Allergy extends Equatable {
  /// Creates the allergy.
  const Allergy({
    required this.allergen,
    this.severity = AllergySeverity.mild,
    this.notes,
  });

  /// What the patient is allergic to.
  final String allergen;

  /// Reaction severity.
  final AllergySeverity severity;

  /// Optional notes.
  final String? notes;

  /// Returns a copy with the provided fields replaced.
  Allergy copyWith(
          {String? allergen, AllergySeverity? severity, String? notes}) =>
      Allergy(
        allergen: allergen ?? this.allergen,
        severity: severity ?? this.severity,
        notes: notes ?? this.notes,
      );

  @override
  List<Object?> get props => [allergen, severity, notes];
}

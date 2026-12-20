import 'package:equatable/equatable.dart';

/// Status of a medical condition.
enum ConditionStatus {
  /// Currently active.
  active('active'),

  /// Under management/treatment.
  managed('managed'),

  /// Resolved.
  resolved('resolved');

  const ConditionStatus(this.wireName);

  /// Stable name used on the wire / in storage.
  final String wireName;

  /// Resolves a [wireName] to a status.
  static ConditionStatus fromWireName(String? name) =>
      ConditionStatus.values
          .where((status) => status.wireName == name)
          .firstOrNull ??
      ConditionStatus.active;
}

/// A medical condition recorded during onboarding.
class MedicalCondition extends Equatable {
  /// Creates the condition.
  const MedicalCondition({
    required this.conditionName,
    this.status = ConditionStatus.active,
    this.diagnosedDate,
    this.notes,
  });

  /// Name of the condition.
  final String conditionName;

  /// Current status.
  final ConditionStatus status;

  /// When the condition was diagnosed.
  final DateTime? diagnosedDate;

  /// Optional notes.
  final String? notes;

  /// Returns a copy with the provided fields replaced.
  MedicalCondition copyWith({
    String? conditionName,
    ConditionStatus? status,
    DateTime? diagnosedDate,
    String? notes,
  }) =>
      MedicalCondition(
        conditionName: conditionName ?? this.conditionName,
        status: status ?? this.status,
        diagnosedDate: diagnosedDate ?? this.diagnosedDate,
        notes: notes ?? this.notes,
      );

  @override
  List<Object?> get props => [conditionName, status, diagnosedDate, notes];
}

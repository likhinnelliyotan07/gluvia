import 'package:equatable/equatable.dart';

import '../../domain/entities/clinical_record.dart';

/// View status for the clinical_records feature.
enum ClinicalRecordsStatus { initial, loading, success, failure }

/// View state for the clinical_records feature.
class ClinicalRecordsState extends Equatable {
  /// Creates the state.
  const ClinicalRecordsState({
    this.status = ClinicalRecordsStatus.initial,
    this.items = const <ClinicalRecord>[],
    this.errorMessage,
  });

  /// Current status.
  final ClinicalRecordsStatus status;

  /// Loaded ClinicalRecords.
  final List<ClinicalRecord> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  ClinicalRecordsState copyWith({
    ClinicalRecordsStatus? status,
    List<ClinicalRecord>? items,
    String? errorMessage,
  }) =>
      ClinicalRecordsState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}

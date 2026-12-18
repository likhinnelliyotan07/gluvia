import 'package:equatable/equatable.dart';

import '../../domain/entities/diagnosis_record.dart';

/// View status for the diagnosis feature.
enum DiagnosisStatus { initial, loading, success, failure }

/// View state for the diagnosis feature.
class DiagnosisState extends Equatable {
  /// Creates the state.
  const DiagnosisState({
    this.status = DiagnosisStatus.initial,
    this.items = const <DiagnosisRecord>[],
    this.errorMessage,
  });

  /// Current status.
  final DiagnosisStatus status;

  /// Loaded DiagnosisRecords.
  final List<DiagnosisRecord> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  DiagnosisState copyWith({
    DiagnosisStatus? status,
    List<DiagnosisRecord>? items,
    String? errorMessage,
  }) =>
      DiagnosisState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}

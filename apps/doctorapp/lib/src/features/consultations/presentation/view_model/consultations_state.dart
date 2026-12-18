import 'package:equatable/equatable.dart';

import '../../domain/entities/consultation_record.dart';

/// View status for the consultations feature.
enum ConsultationsStatus { initial, loading, success, failure }

/// View state for the consultations feature.
class ConsultationsState extends Equatable {
  /// Creates the state.
  const ConsultationsState({
    this.status = ConsultationsStatus.initial,
    this.items = const <ConsultationRecord>[],
    this.errorMessage,
  });

  /// Current status.
  final ConsultationsStatus status;

  /// Loaded ConsultationRecords.
  final List<ConsultationRecord> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  ConsultationsState copyWith({
    ConsultationsStatus? status,
    List<ConsultationRecord>? items,
    String? errorMessage,
  }) =>
      ConsultationsState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}

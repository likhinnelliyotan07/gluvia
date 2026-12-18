import 'package:equatable/equatable.dart';

import '../../domain/entities/audit_event.dart';

/// View status for the audit feature.
enum AuditStatus { initial, loading, success, failure }

/// View state for the audit feature.
class AuditState extends Equatable {
  /// Creates the state.
  const AuditState({
    this.status = AuditStatus.initial,
    this.items = const <AuditEvent>[],
    this.errorMessage,
  });

  /// Current status.
  final AuditStatus status;

  /// Loaded AuditEvents.
  final List<AuditEvent> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  AuditState copyWith({
    AuditStatus? status,
    List<AuditEvent>? items,
    String? errorMessage,
  }) =>
      AuditState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/audit_event.dart';
import '../../domain/repositories/audit_repository.dart';
import 'audit_state.dart';

/// View model for the audit feature.
class AuditCubit extends Cubit<AuditState> {
  /// Creates the cubit.
  AuditCubit({required AuditRepository repository})
      : _repository = repository,
        super(const AuditState());

  final AuditRepository _repository;

  /// Loads the available AuditEvents.
  Future<void> load() async {
    emit(state.copyWith(status: AuditStatus.loading));
    try {
      final items = await _repository.getAuditEvents();
      emit(state.copyWith(status: AuditStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: AuditStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// ExportAuditEvent.
  Future<void> exportAuditEvent(AuditEvent auditEvent) async {
    // TODO(audit): emit progress states and reload after mutation.
    await _repository.exportAuditEvent(auditEvent);
  }
}

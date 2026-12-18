import 'package:glcore/glcore.dart';

import '../entities/audit_event.dart';
import '../repositories/audit_repository.dart';

/// ExportAuditEvent use case for a single auditEvent.
class ExportAuditEvent extends UseCase<void, AuditEvent> {
  /// Creates the use case.
  ExportAuditEvent(this._repository);

  final AuditRepository _repository;

  @override
  Future<void> call(AuditEvent params) => _repository.exportAuditEvent(params);
}

import '../entities/audit_event.dart';

/// Contract for the audit repository.
abstract class AuditRepository {
  /// Loads the available AuditEvents.
  Future<List<AuditEvent>> getAuditEvents();

  /// ExportAuditEvent.
  Future<void> exportAuditEvent(AuditEvent auditEvent);
}

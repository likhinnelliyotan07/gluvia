import 'package:glcore/glcore.dart';

import '../entities/audit_event.dart';
import '../repositories/audit_repository.dart';

/// Loads the list of AuditEvents.
class GetAuditEvents extends UseCase<List<AuditEvent>, NoParams> {
  /// Creates the use case.
  GetAuditEvents(this._repository);

  final AuditRepository _repository;

  @override
  Future<List<AuditEvent>> call(NoParams params) =>
      _repository.getAuditEvents();
}

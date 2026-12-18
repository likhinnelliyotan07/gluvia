import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/audit_event.dart';
import '../../domain/repositories/audit_repository.dart';
import '../datasources/audit_remote_datasource.dart';

/// Implementation of [AuditRepository].
class AuditRepositoryImpl implements AuditRepository {
  /// Creates the repository.
  AuditRepositoryImpl({required AuditRemoteDatasource remote})
      : _remote = remote;

  final AuditRemoteDatasource _remote;

  @override
  Future<List<AuditEvent>> getAuditEvents() async {
    try {
      final models = await _remote.fetchAuditEvents();
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> exportAuditEvent(AuditEvent auditEvent) async {
    // TODO(data): persist through the remote backend.
  }
}

import '../models/audit_event_model.dart';

/// Remote data source contract for the audit feature.
abstract class AuditRemoteDatasource {
  /// Fetches the remote list of AuditEvents.
  Future<List<AuditEventModel>> fetchAuditEvents();
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class AuditRemoteDatasourceImpl implements AuditRemoteDatasource {
  /// Creates the datasource.
  const AuditRemoteDatasourceImpl();

  @override
  Future<List<AuditEventModel>> fetchAuditEvents() async {
    // TODO(data): fetch from the remote backend.
    return const <AuditEventModel>[];
  }
}

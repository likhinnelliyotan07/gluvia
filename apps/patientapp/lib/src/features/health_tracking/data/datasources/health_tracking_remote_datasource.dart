import 'package:glnetwork/glnetwork.dart';
import 'package:supabase_integration/supabase_integration.dart';

import '../../domain/entities/daily_metric.dart';

/// Remote data source contract for the health tracking feature.
abstract class HealthTrackingRemoteDatasource {
  /// Id of the currently signed-in patient, or `null`.
  String? get currentUserId;

  /// Fetches the patient's recent metric rows.
  Future<List<Map<String, dynamic>>> fetchMetrics();

  /// Upserts a metric row.
  Future<void> upsertMetric({
    required String patientId,
    required MetricType type,
    required DateTime date,
    required double value,
  });
}

/// Supabase-backed implementation routed through
/// `package:supabase_integration`; never calls Supabase directly.
class HealthTrackingRemoteDatasourceImpl
    implements HealthTrackingRemoteDatasource {
  /// Creates the datasource.
  HealthTrackingRemoteDatasourceImpl({required SupabaseTableGateway gateway})
      : _gateway = gateway;

  final SupabaseTableGateway _gateway;

  @override
  String? get currentUserId => _gateway.currentUserId;

  @override
  Future<List<Map<String, dynamic>>> fetchMetrics() async {
    final patientId = _requireUserId();
    return _gateway.selectWhere(
      'patient_daily_metrics',
      matchColumn: 'patient_id',
      matchValue: patientId,
      orderBy: 'metric_date',
      ascending: false,
    );
  }

  @override
  Future<void> upsertMetric({
    required String patientId,
    required MetricType type,
    required DateTime date,
    required double value,
  }) =>
      _gateway.upsert(
        'patient_daily_metrics',
        [
          <String, dynamic>{
            'patient_id': patientId,
            'metric_date': date.toIso8601String().split('T').first,
            'metric_type': type.wireName,
            'value': value,
          },
        ],
        onConflict: 'patient_id,metric_date,metric_type',
      );

  String _requireUserId() {
    final userId = _gateway.currentUserId;
    if (userId == null) {
      throw const NetworkException('Sign in to track your metrics.');
    }
    return userId;
  }
}

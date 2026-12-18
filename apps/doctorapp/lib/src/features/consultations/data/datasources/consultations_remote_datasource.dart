import '../models/consultation_record_model.dart';

/// Remote data source contract for the consultations feature.
abstract class ConsultationsRemoteDatasource {
  /// Fetches the remote list of ConsultationRecords.
  Future<List<ConsultationRecordModel>> fetchConsultationRecords();
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class ConsultationsRemoteDatasourceImpl
    implements ConsultationsRemoteDatasource {
  /// Creates the datasource.
  const ConsultationsRemoteDatasourceImpl();

  @override
  Future<List<ConsultationRecordModel>> fetchConsultationRecords() async {
    // TODO(data): fetch from the remote backend.
    return const <ConsultationRecordModel>[];
  }
}

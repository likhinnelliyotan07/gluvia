import '../models/prescription_model.dart';

/// Remote data source contract for the prescriptions feature.
abstract class PrescriptionsRemoteDatasource {
  /// Fetches the remote list of Prescriptions.
  Future<List<PrescriptionModel>> fetchPrescriptions();

  /// IssuePrescription remotely.
  Future<void> issuePrescription(PrescriptionModel model);
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class PrescriptionsRemoteDatasourceImpl
    implements PrescriptionsRemoteDatasource {
  /// Creates the datasource.
  const PrescriptionsRemoteDatasourceImpl();

  @override
  Future<List<PrescriptionModel>> fetchPrescriptions() async {
    // TODO(data): fetch from the remote backend.
    return const <PrescriptionModel>[];
  }

  @override
  Future<void> issuePrescription(PrescriptionModel model) async {
    // TODO(data): persist to the remote backend.
  }
}

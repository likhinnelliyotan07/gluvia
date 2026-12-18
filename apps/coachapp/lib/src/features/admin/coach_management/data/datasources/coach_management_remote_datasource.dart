import '../models/managed_coach_model.dart';

/// Remote data source contract for the coach_management feature.
abstract class CoachManagementRemoteDatasource {
  /// Fetches the remote list of ManagedCoaches.
  Future<List<ManagedCoachModel>> fetchManagedCoaches();
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class CoachManagementRemoteDatasourceImpl
    implements CoachManagementRemoteDatasource {
  /// Creates the datasource.
  const CoachManagementRemoteDatasourceImpl();

  @override
  Future<List<ManagedCoachModel>> fetchManagedCoaches() async {
    // TODO(data): fetch from the remote backend.
    return const <ManagedCoachModel>[];
  }
}

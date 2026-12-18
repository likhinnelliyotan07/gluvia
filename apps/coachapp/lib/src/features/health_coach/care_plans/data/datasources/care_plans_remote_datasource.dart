import '../models/care_plan_model.dart';

/// Remote data source contract for the care_plans feature.
abstract class CarePlansRemoteDatasource {
  /// Fetches the remote list of CarePlans.
  Future<List<CarePlanModel>> fetchCarePlans();
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class CarePlansRemoteDatasourceImpl implements CarePlansRemoteDatasource {
  /// Creates the datasource.
  const CarePlansRemoteDatasourceImpl();

  @override
  Future<List<CarePlanModel>> fetchCarePlans() async {
    // TODO(data): fetch from the remote backend.
    return const <CarePlanModel>[];
  }
}

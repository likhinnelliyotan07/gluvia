import '../models/managed_doctor_model.dart';

/// Remote data source contract for the doctor_management feature.
abstract class DoctorManagementRemoteDatasource {
  /// Fetches the remote list of ManagedDoctors.
  Future<List<ManagedDoctorModel>> fetchManagedDoctors();
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class DoctorManagementRemoteDatasourceImpl
    implements DoctorManagementRemoteDatasource {
  /// Creates the datasource.
  const DoctorManagementRemoteDatasourceImpl();

  @override
  Future<List<ManagedDoctorModel>> fetchManagedDoctors() async {
    // TODO(data): fetch from the remote backend.
    return const <ManagedDoctorModel>[];
  }
}

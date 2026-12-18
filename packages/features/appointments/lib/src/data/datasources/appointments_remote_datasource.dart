import '../models/appointment_model.dart';

/// Remote data source contract for the appointments feature.
abstract class AppointmentsRemoteDatasource {
  /// Fetches the remote list of Appointments.
  Future<List<AppointmentModel>> fetchAppointments();

  /// BookAppointment remotely.
  Future<void> bookAppointment(AppointmentModel model);
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class AppointmentsRemoteDatasourceImpl implements AppointmentsRemoteDatasource {
  /// Creates the datasource.
  const AppointmentsRemoteDatasourceImpl();

  @override
  Future<List<AppointmentModel>> fetchAppointments() async {
    // TODO(data): fetch from the remote backend.
    return const <AppointmentModel>[];
  }

  @override
  Future<void> bookAppointment(AppointmentModel model) async {
    // TODO(data): persist to the remote backend.
  }
}

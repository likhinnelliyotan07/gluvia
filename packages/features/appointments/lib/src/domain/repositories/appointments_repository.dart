import '../entities/appointment.dart';

/// Contract for the appointments repository.
abstract class AppointmentsRepository {
  /// Loads the available Appointments.
  Future<List<Appointment>> getAppointments();

  /// BookAppointment.
  Future<void> bookAppointment(Appointment appointment);
}

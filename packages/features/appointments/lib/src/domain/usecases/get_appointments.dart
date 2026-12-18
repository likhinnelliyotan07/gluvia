import 'package:glcore/glcore.dart';

import '../entities/appointment.dart';
import '../repositories/appointments_repository.dart';

/// Loads the list of Appointments.
class GetAppointments extends UseCase<List<Appointment>, NoParams> {
  /// Creates the use case.
  GetAppointments(this._repository);

  final AppointmentsRepository _repository;

  @override
  Future<List<Appointment>> call(NoParams params) =>
      _repository.getAppointments();
}

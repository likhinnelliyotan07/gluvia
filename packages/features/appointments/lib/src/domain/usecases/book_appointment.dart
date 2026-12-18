import 'package:glcore/glcore.dart';

import '../entities/appointment.dart';
import '../repositories/appointments_repository.dart';

/// BookAppointment.
class BookAppointment extends UseCase<void, Appointment> {
  /// Creates the use case.
  BookAppointment(this._repository);

  final AppointmentsRepository _repository;

  @override
  Future<void> call(Appointment params) => _repository.bookAppointment(params);
}

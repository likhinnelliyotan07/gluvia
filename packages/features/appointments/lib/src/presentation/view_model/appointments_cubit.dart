import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/appointment.dart';
import '../../domain/repositories/appointments_repository.dart';
import 'appointments_state.dart';

/// View model for the appointments feature.
///
/// Kept intentionally small: loading and mutating through the repository.
class AppointmentsCubit extends Cubit<AppointmentsState> {
  /// Creates the cubit.
  AppointmentsCubit({required AppointmentsRepository repository})
      : _repository = repository,
        super(const AppointmentsState());

  final AppointmentsRepository _repository;

  /// Loads the available Appointments.
  Future<void> load() async {
    emit(state.copyWith(status: AppointmentsStatus.loading));
    try {
      final items = await _repository.getAppointments();
      emit(state.copyWith(status: AppointmentsStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: AppointmentsStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// BookAppointment.
  Future<void> bookAppointment(Appointment appointment) async {
    // TODO(appointments): emit progress states and reload after mutation.
    await _repository.bookAppointment(appointment);
  }
}

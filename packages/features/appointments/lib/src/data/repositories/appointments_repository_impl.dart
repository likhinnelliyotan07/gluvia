import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/appointment.dart';
import '../../domain/repositories/appointments_repository.dart';
import '../datasources/appointments_local_datasource.dart';
import '../datasources/appointments_remote_datasource.dart';
import '../models/appointment_model.dart';

/// Implementation of [AppointmentsRepository].
class AppointmentsRepositoryImpl implements AppointmentsRepository {
  /// Creates the repository.
  AppointmentsRepositoryImpl({
    required AppointmentsRemoteDatasource remote,
    AppointmentsLocalDatasource? local,
  })  : _remote = remote,
        _local = local;

  final AppointmentsRemoteDatasource _remote;
  final AppointmentsLocalDatasource? _local;

  @override
  Future<List<Appointment>> getAppointments() async {
    try {
      final models = await _remote.fetchAppointments();
      await _local?.cacheAppointments(models);
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      final cached =
          await _local?.cachedAppointments() ?? const <AppointmentModel>[];
      if (cached.isNotEmpty) {
        return cached.map((model) => model.toEntity()).toList();
      }
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> bookAppointment(Appointment appointment) async {
    // TODO(data): optimistic local update and remote persistence.
    await _remote.bookAppointment(AppointmentModel.fromEntity(appointment));
  }
}

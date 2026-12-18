import '../models/appointment_model.dart';

/// Local cache contract for the appointments feature.
abstract class AppointmentsLocalDatasource {
  /// Reads cached Appointments.
  Future<List<AppointmentModel>> cachedAppointments();

  /// Caches a list of Appointments.
  Future<void> cacheAppointments(List<AppointmentModel> models);
}

/// In-memory placeholder cache.
///
/// TODO(data): back this with the glstorage local storage service.
class AppointmentsLocalDatasourceImpl implements AppointmentsLocalDatasource {
  final Map<String, AppointmentModel> _cache = <String, AppointmentModel>{};

  @override
  Future<List<AppointmentModel>> cachedAppointments() async =>
      _cache.values.toList(growable: false);

  @override
  Future<void> cacheAppointments(List<AppointmentModel> models) async {
    _cache
      ..clear()
      ..addEntries(models.map((model) => MapEntry(model.id, model)));
  }
}

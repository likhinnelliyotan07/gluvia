import '../models/prescription_model.dart';

/// Local cache contract for the prescriptions feature.
abstract class PrescriptionsLocalDatasource {
  /// Reads cached Prescriptions.
  Future<List<PrescriptionModel>> cachedPrescriptions();

  /// Caches a list of Prescriptions.
  Future<void> cachePrescriptions(List<PrescriptionModel> models);
}

/// In-memory placeholder cache.
///
/// TODO(data): back this with the glstorage local storage service.
class PrescriptionsLocalDatasourceImpl implements PrescriptionsLocalDatasource {
  final Map<String, PrescriptionModel> _cache = <String, PrescriptionModel>{};

  @override
  Future<List<PrescriptionModel>> cachedPrescriptions() async =>
      _cache.values.toList(growable: false);

  @override
  Future<void> cachePrescriptions(List<PrescriptionModel> models) async {
    _cache
      ..clear()
      ..addEntries(models.map((model) => MapEntry(model.id, model)));
  }
}

import '../models/clinical_record_model.dart';

/// Local cache contract for the clinical_records feature.
abstract class ClinicalRecordsLocalDatasource {
  /// Reads cached ClinicalRecords.
  Future<List<ClinicalRecordModel>> cachedClinicalRecords();

  /// Caches a list of ClinicalRecords.
  Future<void> cacheClinicalRecords(List<ClinicalRecordModel> models);
}

/// In-memory placeholder cache.
///
/// TODO(data): back this with the glstorage local storage service.
class ClinicalRecordsLocalDatasourceImpl
    implements ClinicalRecordsLocalDatasource {
  final Map<String, ClinicalRecordModel> _cache =
      <String, ClinicalRecordModel>{};

  @override
  Future<List<ClinicalRecordModel>> cachedClinicalRecords() async =>
      _cache.values.toList(growable: false);

  @override
  Future<void> cacheClinicalRecords(List<ClinicalRecordModel> models) async {
    _cache
      ..clear()
      ..addEntries(models.map((model) => MapEntry(model.id, model)));
  }
}

import '../models/patient_profile_model.dart';

/// Local cache contract for the patient_management feature.
abstract class PatientManagementLocalDatasource {
  /// Reads cached PatientProfiles.
  Future<List<PatientProfileModel>> cachedPatientProfiles();

  /// Caches a list of PatientProfiles.
  Future<void> cachePatientProfiles(List<PatientProfileModel> models);
}

/// In-memory placeholder cache.
///
/// TODO(data): back this with the glstorage local storage service.
class PatientManagementLocalDatasourceImpl
    implements PatientManagementLocalDatasource {
  final Map<String, PatientProfileModel> _cache =
      <String, PatientProfileModel>{};

  @override
  Future<List<PatientProfileModel>> cachedPatientProfiles() async =>
      _cache.values.toList(growable: false);

  @override
  Future<void> cachePatientProfiles(List<PatientProfileModel> models) async {
    _cache
      ..clear()
      ..addEntries(models.map((model) => MapEntry(model.id, model)));
  }
}

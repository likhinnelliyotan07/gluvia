import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/patient_summary.dart';
import '../../domain/repositories/patients_repository.dart';
import '../datasources/patients_remote_datasource.dart';

/// Implementation of [PatientsRepository].
class PatientsRepositoryImpl implements PatientsRepository {
  /// Creates the repository.
  PatientsRepositoryImpl({required PatientsRemoteDatasource remote})
      : _remote = remote;

  final PatientsRemoteDatasource _remote;

  @override
  Future<List<PatientSummary>> getPatientSummaries() async {
    try {
      final models = await _remote.fetchPatientSummaries();
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> enrollPatient(PatientSummary patientSummary) async {
    // TODO(data): persist through the remote backend.
  }
}

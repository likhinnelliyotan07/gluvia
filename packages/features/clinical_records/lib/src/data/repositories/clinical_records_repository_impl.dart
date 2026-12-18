import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/clinical_record.dart';
import '../../domain/repositories/clinical_records_repository.dart';
import '../datasources/clinical_records_local_datasource.dart';
import '../datasources/clinical_records_remote_datasource.dart';
import '../models/clinical_record_model.dart';

/// Implementation of [ClinicalRecordsRepository].
class ClinicalRecordsRepositoryImpl implements ClinicalRecordsRepository {
  /// Creates the repository.
  ClinicalRecordsRepositoryImpl({
    required ClinicalRecordsRemoteDatasource remote,
    ClinicalRecordsLocalDatasource? local,
  })  : _remote = remote,
        _local = local;

  final ClinicalRecordsRemoteDatasource _remote;
  final ClinicalRecordsLocalDatasource? _local;

  @override
  Future<List<ClinicalRecord>> getClinicalRecords() async {
    try {
      final models = await _remote.fetchClinicalRecords();
      await _local?.cacheClinicalRecords(models);
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      final cached = await _local?.cachedClinicalRecords() ??
          const <ClinicalRecordModel>[];
      if (cached.isNotEmpty) {
        return cached.map((model) => model.toEntity()).toList();
      }
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> saveClinicalRecord(ClinicalRecord clinicalRecord) async {
    // TODO(data): optimistic local update and remote persistence.
    await _remote
        .saveClinicalRecord(ClinicalRecordModel.fromEntity(clinicalRecord));
  }
}

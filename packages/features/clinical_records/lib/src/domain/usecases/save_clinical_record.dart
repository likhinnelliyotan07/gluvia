import 'package:glcore/glcore.dart';

import '../entities/clinical_record.dart';
import '../repositories/clinical_records_repository.dart';

/// SaveClinicalRecord.
class SaveClinicalRecord extends UseCase<void, ClinicalRecord> {
  /// Creates the use case.
  SaveClinicalRecord(this._repository);

  final ClinicalRecordsRepository _repository;

  @override
  Future<void> call(ClinicalRecord params) =>
      _repository.saveClinicalRecord(params);
}

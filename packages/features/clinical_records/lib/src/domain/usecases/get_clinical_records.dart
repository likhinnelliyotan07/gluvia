import 'package:glcore/glcore.dart';

import '../entities/clinical_record.dart';
import '../repositories/clinical_records_repository.dart';

/// Loads the list of ClinicalRecords.
class GetClinicalRecords extends UseCase<List<ClinicalRecord>, NoParams> {
  /// Creates the use case.
  GetClinicalRecords(this._repository);

  final ClinicalRecordsRepository _repository;

  @override
  Future<List<ClinicalRecord>> call(NoParams params) =>
      _repository.getClinicalRecords();
}

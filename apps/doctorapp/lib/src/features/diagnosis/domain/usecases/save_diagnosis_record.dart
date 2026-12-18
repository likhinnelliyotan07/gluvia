import 'package:glcore/glcore.dart';

import '../entities/diagnosis_record.dart';
import '../repositories/diagnosis_repository.dart';

/// SaveDiagnosisRecord use case for a single diagnosisRecord.
class SaveDiagnosisRecord extends UseCase<void, DiagnosisRecord> {
  /// Creates the use case.
  SaveDiagnosisRecord(this._repository);

  final DiagnosisRepository _repository;

  @override
  Future<void> call(DiagnosisRecord params) =>
      _repository.saveDiagnosisRecord(params);
}

import 'package:glcore/glcore.dart';

import '../entities/diagnosis_record.dart';
import '../repositories/diagnosis_repository.dart';

/// Loads the list of DiagnosisRecords.
class GetDiagnosisRecords extends UseCase<List<DiagnosisRecord>, NoParams> {
  /// Creates the use case.
  GetDiagnosisRecords(this._repository);

  final DiagnosisRepository _repository;

  @override
  Future<List<DiagnosisRecord>> call(NoParams params) =>
      _repository.getDiagnosisRecords();
}

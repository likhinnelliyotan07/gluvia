import 'package:glcore/glcore.dart';

import '../entities/assessment_record.dart';
import '../repositories/assessments_repository.dart';

/// Loads the list of AssessmentRecords.
class GetAssessmentRecords extends UseCase<List<AssessmentRecord>, NoParams> {
  /// Creates the use case.
  GetAssessmentRecords(this._repository);

  final AssessmentsRepository _repository;

  @override
  Future<List<AssessmentRecord>> call(NoParams params) =>
      _repository.getAssessmentRecords();
}

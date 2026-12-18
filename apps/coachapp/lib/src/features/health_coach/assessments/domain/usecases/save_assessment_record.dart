import 'package:glcore/glcore.dart';

import '../entities/assessment_record.dart';
import '../repositories/assessments_repository.dart';

/// SaveAssessmentRecord use case for a single assessmentRecord.
class SaveAssessmentRecord extends UseCase<void, AssessmentRecord> {
  /// Creates the use case.
  SaveAssessmentRecord(this._repository);

  final AssessmentsRepository _repository;

  @override
  Future<void> call(AssessmentRecord params) =>
      _repository.saveAssessmentRecord(params);
}

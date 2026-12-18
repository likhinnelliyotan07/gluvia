import '../entities/assessment_record.dart';

/// Contract for the assessments repository.
abstract class AssessmentsRepository {
  /// Loads the available AssessmentRecords.
  Future<List<AssessmentRecord>> getAssessmentRecords();

  /// SaveAssessmentRecord.
  Future<void> saveAssessmentRecord(AssessmentRecord assessmentRecord);
}

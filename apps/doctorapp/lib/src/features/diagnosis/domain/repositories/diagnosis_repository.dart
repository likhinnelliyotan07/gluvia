import '../entities/diagnosis_record.dart';

/// Contract for the diagnosis repository.
abstract class DiagnosisRepository {
  /// Loads the available DiagnosisRecords.
  Future<List<DiagnosisRecord>> getDiagnosisRecords();

  /// SaveDiagnosisRecord.
  Future<void> saveDiagnosisRecord(DiagnosisRecord diagnosisRecord);
}

import '../entities/clinical_record.dart';

/// Contract for the clinical_records repository.
abstract class ClinicalRecordsRepository {
  /// Loads the available ClinicalRecords.
  Future<List<ClinicalRecord>> getClinicalRecords();

  /// SaveClinicalRecord.
  Future<void> saveClinicalRecord(ClinicalRecord clinicalRecord);
}

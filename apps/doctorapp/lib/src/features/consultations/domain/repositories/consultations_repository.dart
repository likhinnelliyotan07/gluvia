import '../entities/consultation_record.dart';

/// Contract for the consultations repository.
abstract class ConsultationsRepository {
  /// Loads the available ConsultationRecords.
  Future<List<ConsultationRecord>> getConsultationRecords();

  /// ScheduleConsultation.
  Future<void> scheduleConsultation(ConsultationRecord consultationRecord);
}

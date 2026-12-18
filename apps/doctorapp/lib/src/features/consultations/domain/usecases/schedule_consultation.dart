import 'package:glcore/glcore.dart';

import '../entities/consultation_record.dart';
import '../repositories/consultations_repository.dart';

/// ScheduleConsultation use case for a single consultationRecord.
class ScheduleConsultation extends UseCase<void, ConsultationRecord> {
  /// Creates the use case.
  ScheduleConsultation(this._repository);

  final ConsultationsRepository _repository;

  @override
  Future<void> call(ConsultationRecord params) =>
      _repository.scheduleConsultation(params);
}

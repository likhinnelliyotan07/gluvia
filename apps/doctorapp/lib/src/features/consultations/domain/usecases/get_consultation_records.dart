import 'package:glcore/glcore.dart';

import '../entities/consultation_record.dart';
import '../repositories/consultations_repository.dart';

/// Loads the list of ConsultationRecords.
class GetConsultationRecords
    extends UseCase<List<ConsultationRecord>, NoParams> {
  /// Creates the use case.
  GetConsultationRecords(this._repository);

  final ConsultationsRepository _repository;

  @override
  Future<List<ConsultationRecord>> call(NoParams params) =>
      _repository.getConsultationRecords();
}

import 'package:glcore/glcore.dart';

import '../entities/consultation_call.dart';
import '../repositories/video_consultation_repository.dart';

/// Loads the list of ConsultationCalls.
class GetConsultationCalls extends UseCase<List<ConsultationCall>, NoParams> {
  /// Creates the use case.
  GetConsultationCalls(this._repository);

  final VideoConsultationRepository _repository;

  @override
  Future<List<ConsultationCall>> call(NoParams params) =>
      _repository.getConsultationCalls();
}

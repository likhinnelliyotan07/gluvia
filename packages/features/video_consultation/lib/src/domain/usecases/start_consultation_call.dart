import 'package:glcore/glcore.dart';

import '../entities/consultation_call.dart';
import '../repositories/video_consultation_repository.dart';

/// StartConsultationCall.
class StartConsultationCall extends UseCase<void, ConsultationCall> {
  /// Creates the use case.
  StartConsultationCall(this._repository);

  final VideoConsultationRepository _repository;

  @override
  Future<void> call(ConsultationCall params) =>
      _repository.startConsultationCall(params);
}

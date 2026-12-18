import 'package:glcore/glcore.dart';

import '../entities/prescription.dart';
import '../repositories/prescriptions_repository.dart';

/// Loads the list of Prescriptions.
class GetPrescriptions extends UseCase<List<Prescription>, NoParams> {
  /// Creates the use case.
  GetPrescriptions(this._repository);

  final PrescriptionsRepository _repository;

  @override
  Future<List<Prescription>> call(NoParams params) =>
      _repository.getPrescriptions();
}

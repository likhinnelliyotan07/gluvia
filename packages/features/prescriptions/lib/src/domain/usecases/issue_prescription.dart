import 'package:glcore/glcore.dart';

import '../entities/prescription.dart';
import '../repositories/prescriptions_repository.dart';

/// IssuePrescription.
class IssuePrescription extends UseCase<void, Prescription> {
  /// Creates the use case.
  IssuePrescription(this._repository);

  final PrescriptionsRepository _repository;

  @override
  Future<void> call(Prescription params) =>
      _repository.issuePrescription(params);
}

import 'package:glcore/glcore.dart';

import '../entities/managed_coach.dart';
import '../repositories/coach_management_repository.dart';

/// UpdateManagedCoach use case for a single managedCoach.
class UpdateManagedCoach extends UseCase<void, ManagedCoach> {
  /// Creates the use case.
  UpdateManagedCoach(this._repository);

  final CoachManagementRepository _repository;

  @override
  Future<void> call(ManagedCoach params) =>
      _repository.updateManagedCoach(params);
}

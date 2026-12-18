import 'package:glcore/glcore.dart';

import '../entities/managed_coach.dart';
import '../repositories/coach_management_repository.dart';

/// Loads the list of ManagedCoaches.
class GetManagedCoaches extends UseCase<List<ManagedCoach>, NoParams> {
  /// Creates the use case.
  GetManagedCoaches(this._repository);

  final CoachManagementRepository _repository;

  @override
  Future<List<ManagedCoach>> call(NoParams params) =>
      _repository.getManagedCoaches();
}

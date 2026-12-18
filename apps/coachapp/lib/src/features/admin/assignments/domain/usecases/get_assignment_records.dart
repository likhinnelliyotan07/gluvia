import 'package:glcore/glcore.dart';

import '../entities/assignment_record.dart';
import '../repositories/assignments_repository.dart';

/// Loads the list of AssignmentRecords.
class GetAssignmentRecords extends UseCase<List<AssignmentRecord>, NoParams> {
  /// Creates the use case.
  GetAssignmentRecords(this._repository);

  final AssignmentsRepository _repository;

  @override
  Future<List<AssignmentRecord>> call(NoParams params) =>
      _repository.getAssignmentRecords();
}

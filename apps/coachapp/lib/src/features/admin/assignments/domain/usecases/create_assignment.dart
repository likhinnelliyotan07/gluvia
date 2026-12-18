import 'package:glcore/glcore.dart';

import '../entities/assignment_record.dart';
import '../repositories/assignments_repository.dart';

/// CreateAssignment use case for a single assignmentRecord.
class CreateAssignment extends UseCase<void, AssignmentRecord> {
  /// Creates the use case.
  CreateAssignment(this._repository);

  final AssignmentsRepository _repository;

  @override
  Future<void> call(AssignmentRecord params) =>
      _repository.createAssignment(params);
}

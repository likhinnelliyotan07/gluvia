import '../entities/assignment_record.dart';

/// Contract for the assignments repository.
abstract class AssignmentsRepository {
  /// Loads the available AssignmentRecords.
  Future<List<AssignmentRecord>> getAssignmentRecords();

  /// CreateAssignment.
  Future<void> createAssignment(AssignmentRecord assignmentRecord);
}

import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/assignment_record.dart';
import '../../domain/repositories/assignments_repository.dart';
import '../datasources/assignments_remote_datasource.dart';

/// Implementation of [AssignmentsRepository].
class AssignmentsRepositoryImpl implements AssignmentsRepository {
  /// Creates the repository.
  AssignmentsRepositoryImpl({required AssignmentsRemoteDatasource remote})
      : _remote = remote;

  final AssignmentsRemoteDatasource _remote;

  @override
  Future<List<AssignmentRecord>> getAssignmentRecords() async {
    try {
      final models = await _remote.fetchAssignmentRecords();
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> createAssignment(AssignmentRecord assignmentRecord) async {
    // TODO(data): persist through the remote backend.
  }
}

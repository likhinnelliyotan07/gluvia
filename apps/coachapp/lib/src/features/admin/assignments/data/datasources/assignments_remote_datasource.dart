import '../models/assignment_record_model.dart';

/// Remote data source contract for the assignments feature.
abstract class AssignmentsRemoteDatasource {
  /// Fetches the remote list of AssignmentRecords.
  Future<List<AssignmentRecordModel>> fetchAssignmentRecords();
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class AssignmentsRemoteDatasourceImpl implements AssignmentsRemoteDatasource {
  /// Creates the datasource.
  const AssignmentsRemoteDatasourceImpl();

  @override
  Future<List<AssignmentRecordModel>> fetchAssignmentRecords() async {
    // TODO(data): fetch from the remote backend.
    return const <AssignmentRecordModel>[];
  }
}

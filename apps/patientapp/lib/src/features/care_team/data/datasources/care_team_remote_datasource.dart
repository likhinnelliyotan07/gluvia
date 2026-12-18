import '../models/care_team_member_model.dart';

/// Remote data source contract for the care_team feature.
abstract class CareTeamRemoteDatasource {
  /// Fetches the remote list of CareTeamMembers.
  Future<List<CareTeamMemberModel>> fetchCareTeamMembers();
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class CareTeamRemoteDatasourceImpl implements CareTeamRemoteDatasource {
  /// Creates the datasource.
  const CareTeamRemoteDatasourceImpl();

  @override
  Future<List<CareTeamMemberModel>> fetchCareTeamMembers() async {
    // TODO(data): fetch from the remote backend.
    return const <CareTeamMemberModel>[];
  }
}

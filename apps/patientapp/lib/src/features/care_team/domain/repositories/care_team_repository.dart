import '../entities/care_team_member.dart';

/// Contract for the care_team repository.
abstract class CareTeamRepository {
  /// Loads the available CareTeamMembers.
  Future<List<CareTeamMember>> getCareTeamMembers();

  /// UpdateCareTeamMember.
  Future<void> updateCareTeamMember(CareTeamMember careTeamMember);
}

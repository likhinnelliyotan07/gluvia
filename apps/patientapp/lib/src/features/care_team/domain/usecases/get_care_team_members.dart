import 'package:glcore/glcore.dart';

import '../entities/care_team_member.dart';
import '../repositories/care_team_repository.dart';

/// Loads the list of CareTeamMembers.
class GetCareTeamMembers extends UseCase<List<CareTeamMember>, NoParams> {
  /// Creates the use case.
  GetCareTeamMembers(this._repository);

  final CareTeamRepository _repository;

  @override
  Future<List<CareTeamMember>> call(NoParams params) =>
      _repository.getCareTeamMembers();
}

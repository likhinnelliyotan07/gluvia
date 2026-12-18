import 'package:glcore/glcore.dart';

import '../entities/care_team_member.dart';
import '../repositories/care_team_repository.dart';

/// UpdateCareTeamMember use case for a single careTeamMember.
class UpdateCareTeamMember extends UseCase<void, CareTeamMember> {
  /// Creates the use case.
  UpdateCareTeamMember(this._repository);

  final CareTeamRepository _repository;

  @override
  Future<void> call(CareTeamMember params) =>
      _repository.updateCareTeamMember(params);
}

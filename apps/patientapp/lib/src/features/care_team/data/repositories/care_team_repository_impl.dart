import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/care_team_member.dart';
import '../../domain/repositories/care_team_repository.dart';
import '../datasources/care_team_remote_datasource.dart';

/// Implementation of [CareTeamRepository].
class CareTeamRepositoryImpl implements CareTeamRepository {
  /// Creates the repository.
  CareTeamRepositoryImpl({required CareTeamRemoteDatasource remote})
      : _remote = remote;

  final CareTeamRemoteDatasource _remote;

  @override
  Future<List<CareTeamMember>> getCareTeamMembers() async {
    try {
      final models = await _remote.fetchCareTeamMembers();
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> updateCareTeamMember(CareTeamMember careTeamMember) async {
    // TODO(data): persist through the remote backend.
  }
}

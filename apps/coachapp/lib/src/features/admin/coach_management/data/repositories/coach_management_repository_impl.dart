import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/managed_coach.dart';
import '../../domain/repositories/coach_management_repository.dart';
import '../datasources/coach_management_remote_datasource.dart';

/// Implementation of [CoachManagementRepository].
class CoachManagementRepositoryImpl implements CoachManagementRepository {
  /// Creates the repository.
  CoachManagementRepositoryImpl(
      {required CoachManagementRemoteDatasource remote})
      : _remote = remote;

  final CoachManagementRemoteDatasource _remote;

  @override
  Future<List<ManagedCoach>> getManagedCoaches() async {
    try {
      final models = await _remote.fetchManagedCoaches();
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> updateManagedCoach(ManagedCoach managedCoach) async {
    // TODO(data): persist through the remote backend.
  }
}

import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/follow_up_task.dart';
import '../../domain/repositories/follow_ups_repository.dart';
import '../datasources/follow_ups_remote_datasource.dart';

/// Implementation of [FollowUpsRepository].
class FollowUpsRepositoryImpl implements FollowUpsRepository {
  /// Creates the repository.
  FollowUpsRepositoryImpl({required FollowUpsRemoteDatasource remote})
      : _remote = remote;

  final FollowUpsRemoteDatasource _remote;

  @override
  Future<List<FollowUpTask>> getFollowUpTasks() async {
    try {
      final models = await _remote.fetchFollowUpTasks();
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> completeFollowUpTask(FollowUpTask followUpTask) async {
    // TODO(data): persist through the remote backend.
  }
}

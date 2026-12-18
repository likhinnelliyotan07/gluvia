import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/care_plan.dart';
import '../../domain/repositories/care_plans_repository.dart';
import '../datasources/care_plans_remote_datasource.dart';

/// Implementation of [CarePlansRepository].
class CarePlansRepositoryImpl implements CarePlansRepository {
  /// Creates the repository.
  CarePlansRepositoryImpl({required CarePlansRemoteDatasource remote})
      : _remote = remote;

  final CarePlansRemoteDatasource _remote;

  @override
  Future<List<CarePlan>> getCarePlans() async {
    try {
      final models = await _remote.fetchCarePlans();
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> saveCarePlan(CarePlan carePlan) async {
    // TODO(data): persist through the remote backend.
  }
}

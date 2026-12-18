import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/prescription.dart';
import '../../domain/repositories/prescriptions_repository.dart';
import '../datasources/prescriptions_local_datasource.dart';
import '../datasources/prescriptions_remote_datasource.dart';
import '../models/prescription_model.dart';

/// Implementation of [PrescriptionsRepository].
class PrescriptionsRepositoryImpl implements PrescriptionsRepository {
  /// Creates the repository.
  PrescriptionsRepositoryImpl({
    required PrescriptionsRemoteDatasource remote,
    PrescriptionsLocalDatasource? local,
  })  : _remote = remote,
        _local = local;

  final PrescriptionsRemoteDatasource _remote;
  final PrescriptionsLocalDatasource? _local;

  @override
  Future<List<Prescription>> getPrescriptions() async {
    try {
      final models = await _remote.fetchPrescriptions();
      await _local?.cachePrescriptions(models);
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      final cached =
          await _local?.cachedPrescriptions() ?? const <PrescriptionModel>[];
      if (cached.isNotEmpty) {
        return cached.map((model) => model.toEntity()).toList();
      }
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> issuePrescription(Prescription prescription) async {
    // TODO(data): optimistic local update and remote persistence.
    await _remote.issuePrescription(PrescriptionModel.fromEntity(prescription));
  }
}

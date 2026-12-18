import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/integrated_device.dart';
import '../../domain/repositories/device_integrations_repository.dart';
import '../datasources/device_integrations_remote_datasource.dart';

/// Implementation of [DeviceIntegrationsRepository].
class DeviceIntegrationsRepositoryImpl implements DeviceIntegrationsRepository {
  /// Creates the repository.
  DeviceIntegrationsRepositoryImpl(
      {required DeviceIntegrationsRemoteDatasource remote})
      : _remote = remote;

  final DeviceIntegrationsRemoteDatasource _remote;

  @override
  Future<List<IntegratedDevice>> getIntegratedDevices() async {
    try {
      final models = await _remote.fetchIntegratedDevices();
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> registerIntegratedDevice(
      IntegratedDevice integratedDevice) async {
    // TODO(data): persist through the remote backend.
  }
}

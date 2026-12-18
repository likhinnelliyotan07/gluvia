import 'package:glcore/glcore.dart';

import '../entities/integrated_device.dart';
import '../repositories/device_integrations_repository.dart';

/// RegisterIntegratedDevice use case for a single integratedDevice.
class RegisterIntegratedDevice extends UseCase<void, IntegratedDevice> {
  /// Creates the use case.
  RegisterIntegratedDevice(this._repository);

  final DeviceIntegrationsRepository _repository;

  @override
  Future<void> call(IntegratedDevice params) =>
      _repository.registerIntegratedDevice(params);
}

import 'package:glcore/glcore.dart';

import '../entities/integrated_device.dart';
import '../repositories/device_integrations_repository.dart';

/// Loads the list of IntegratedDevices.
class GetIntegratedDevices extends UseCase<List<IntegratedDevice>, NoParams> {
  /// Creates the use case.
  GetIntegratedDevices(this._repository);

  final DeviceIntegrationsRepository _repository;

  @override
  Future<List<IntegratedDevice>> call(NoParams params) =>
      _repository.getIntegratedDevices();
}

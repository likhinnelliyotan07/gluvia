import '../entities/integrated_device.dart';

/// Contract for the device_integrations repository.
abstract class DeviceIntegrationsRepository {
  /// Loads the available IntegratedDevices.
  Future<List<IntegratedDevice>> getIntegratedDevices();

  /// RegisterIntegratedDevice.
  Future<void> registerIntegratedDevice(IntegratedDevice integratedDevice);
}

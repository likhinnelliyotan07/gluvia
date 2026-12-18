import '../models/integrated_device_model.dart';

/// Remote data source contract for the device_integrations feature.
abstract class DeviceIntegrationsRemoteDatasource {
  /// Fetches the remote list of IntegratedDevices.
  Future<List<IntegratedDeviceModel>> fetchIntegratedDevices();
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class DeviceIntegrationsRemoteDatasourceImpl
    implements DeviceIntegrationsRemoteDatasource {
  /// Creates the datasource.
  const DeviceIntegrationsRemoteDatasourceImpl();

  @override
  Future<List<IntegratedDeviceModel>> fetchIntegratedDevices() async {
    // TODO(data): fetch from the remote backend.
    return const <IntegratedDeviceModel>[];
  }
}

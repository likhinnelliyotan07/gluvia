import '../contracts/cgm_device_connector.dart';
import 'cgm_adapter_registry.dart';

/// Contract for creating CGM connectors.
abstract class CgmAdapterFactory {
  /// Creates the connector for [vendorId], when registered.
  CgmDeviceConnector? create(String vendorId);
}

/// Registry-backed factory implementation.
class CgmAdapterFactoryImpl implements CgmAdapterFactory {
  /// Creates the factory over [registry].
  const CgmAdapterFactoryImpl(this.registry);

  /// The adapter registry.
  final CgmAdapterRegistry registry;

  @override
  CgmDeviceConnector? create(String vendorId) =>
      registry.connectorFor(vendorId);
}

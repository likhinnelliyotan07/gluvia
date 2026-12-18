import '../contracts/cgm_device_connector.dart';

/// Registry of available CGM vendor adapters.
class CgmAdapterRegistry {
  final Map<String, CgmDeviceConnector> _connectors =
      <String, CgmDeviceConnector>{};

  /// Registers a connector by its vendor id.
  void register(CgmDeviceConnector connector) {
    _connectors[connector.descriptor.vendorId] = connector;
  }

  /// Looks a connector up by vendor id.
  CgmDeviceConnector? connectorFor(String vendorId) => _connectors[vendorId];

  /// All registered vendor ids.
  List<String> get availableVendors => _connectors.keys.toList(growable: false);
}

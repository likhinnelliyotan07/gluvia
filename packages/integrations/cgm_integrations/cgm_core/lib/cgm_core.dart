/// Provider-neutral CGM integration contracts.
///
/// Vendor adapters (abbott/dexcom/medtronic) implement these contracts; no
/// vendor SDK is referenced here.
library;

export 'src/contracts/cgm_device_connector.dart';
export 'src/entities/cgm_vendor_descriptor.dart';
export 'src/entities/cgm_raw_reading.dart';
export 'src/capabilities/cgm_capabilities.dart';
export 'src/factory/cgm_adapter_registry.dart';
export 'src/factory/cgm_adapter_factory.dart';

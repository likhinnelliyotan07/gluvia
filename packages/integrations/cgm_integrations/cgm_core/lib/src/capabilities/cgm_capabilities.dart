import 'package:equatable/equatable.dart';

/// Capabilities a vendor adapter can support.
enum CgmCapability {
  /// Live reading stream.
  realtimeStreaming,

  /// Bulk historical download.
  historicalSync,

  /// Calibration events.
  calibrationEvents,

  /// Sensor age/ expiry reporting.
  sensorAge,
}

/// Capability set of a vendor adapter.
class CgmCapabilities extends Equatable {
  /// Creates a capability set.
  const CgmCapabilities(this.values);

  /// All supported capabilities.
  final Set<CgmCapability> values;

  /// Whether [capability] is supported.
  bool supports(CgmCapability capability) => values.contains(capability);

  @override
  List<Object?> get props => [values];
}

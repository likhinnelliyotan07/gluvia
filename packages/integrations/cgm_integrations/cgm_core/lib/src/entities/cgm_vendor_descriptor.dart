import 'package:equatable/equatable.dart';

import '../capabilities/cgm_capabilities.dart';

/// Describes a CGM vendor/adapter.
class CgmVendorDescriptor extends Equatable {
  /// Creates a descriptor.
  const CgmVendorDescriptor({
    required this.vendorId,
    required this.displayName,
    required this.capabilities,
  });

  /// Stable vendor identifier (e.g. `abbott`).
  final String vendorId;

  /// Vendor display name (metadata, not localized UI copy).
  final String displayName;

  /// Capabilities supported by this vendor's devices.
  final CgmCapabilities capabilities;

  @override
  List<Object?> get props => [vendorId, displayName, capabilities];
}

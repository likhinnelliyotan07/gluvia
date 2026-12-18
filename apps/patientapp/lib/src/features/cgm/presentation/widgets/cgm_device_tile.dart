import 'package:flutter/material.dart';
import 'package:cgm/cgm.dart';

/// App-specific tile composing the shared device status card.
class CgmDeviceTile extends StatelessWidget {
  /// Creates the tile.
  const CgmDeviceTile({super.key, required this.device, this.onTap});

  /// The device to render.
  final CgmDevice device;

  /// Optional tap action.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: DeviceStatusCard(device: device),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../domain/entities/cgm_device.dart';

/// Status card for a registered CGM device.
class DeviceStatusCard extends StatelessWidget {
  /// Creates the card.
  const DeviceStatusCard({super.key, required this.device, this.onTap});

  /// The device to render.
  final CgmDevice device;

  /// Optional tap action.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final battery = device.batteryPercent;
    return GlCard(
      onTap: onTap,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(device.modelName, style: textTheme.titleMedium),
                const SizedBox(height: GlSpacing.xs),
                Text(
                  device.vendorId,
                  style: textTheme.bodySmall,
                ),
              ],
            ),
          ),
          if (battery != null) ...[
            Text('$battery%', style: textTheme.bodySmall),
            const SizedBox(width: GlSpacing.md),
          ],
          GlStatusIndicator(
            status: switch (device.status) {
              CgmDeviceStatus.connected => GlStatusTone.active,
              CgmDeviceStatus.syncing => GlStatusTone.pending,
              CgmDeviceStatus.disconnected => GlStatusTone.inactive,
            },
          ),
        ],
      ),
    );
  }
}

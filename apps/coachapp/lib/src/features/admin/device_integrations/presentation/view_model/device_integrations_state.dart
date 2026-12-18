import 'package:equatable/equatable.dart';

import '../../domain/entities/integrated_device.dart';

/// View status for the device_integrations feature.
enum DeviceIntegrationsStatus { initial, loading, success, failure }

/// View state for the device_integrations feature.
class DeviceIntegrationsState extends Equatable {
  /// Creates the state.
  const DeviceIntegrationsState({
    this.status = DeviceIntegrationsStatus.initial,
    this.items = const <IntegratedDevice>[],
    this.errorMessage,
  });

  /// Current status.
  final DeviceIntegrationsStatus status;

  /// Loaded IntegratedDevices.
  final List<IntegratedDevice> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  DeviceIntegrationsState copyWith({
    DeviceIntegrationsStatus? status,
    List<IntegratedDevice>? items,
    String? errorMessage,
  }) =>
      DeviceIntegrationsState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}

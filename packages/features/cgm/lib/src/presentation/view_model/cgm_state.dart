import 'package:equatable/equatable.dart';

import '../../domain/entities/cgm_device.dart';
import '../../domain/entities/glucose_reading.dart';

/// View status for the CGM feature.
enum CgmStatus { initial, loading, success, failure }

/// View state for the CGM feature.
class CgmState extends Equatable {
  /// Creates the state.
  const CgmState({
    this.status = CgmStatus.initial,
    this.devices = const <CgmDevice>[],
    this.readings = const <GlucoseReading>[],
    this.selectedDeviceId,
    this.errorMessage,
  });

  /// Current status.
  final CgmStatus status;

  /// Registered devices.
  final List<CgmDevice> devices;

  /// Readings for the selected device.
  final List<GlucoseReading> readings;

  /// Selected device, when any.
  final String? selectedDeviceId;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  CgmState copyWith({
    CgmStatus? status,
    List<CgmDevice>? devices,
    List<GlucoseReading>? readings,
    String? selectedDeviceId,
    String? errorMessage,
  }) =>
      CgmState(
        status: status ?? this.status,
        devices: devices ?? this.devices,
        readings: readings ?? this.readings,
        selectedDeviceId: selectedDeviceId ?? this.selectedDeviceId,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props =>
      [status, devices, readings, selectedDeviceId, errorMessage];
}

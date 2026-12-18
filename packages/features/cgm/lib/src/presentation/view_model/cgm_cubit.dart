import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/cgm_device.dart';
import '../../domain/repositories/cgm_repository.dart';
import 'cgm_state.dart';

/// View model for the CGM feature.
class CgmCubit extends Cubit<CgmState> {
  /// Creates the cubit.
  CgmCubit({required CgmRepository repository})
      : _repository = repository,
        super(const CgmState());

  final CgmRepository _repository;

  /// Loads devices and selects the first one (if any).
  Future<void> load() async {
    emit(state.copyWith(status: CgmStatus.loading));
    try {
      final devices = await _repository.getDevices();
      final selected =
          state.selectedDeviceId ?? (devices.isEmpty ? null : devices.first.id);
      emit(
        state.copyWith(
          status: CgmStatus.success,
          devices: devices,
          selectedDeviceId: selected,
        ),
      );
      if (selected != null) {
        await selectDevice(selected);
      }
    } on Failure catch (error) {
      emit(state.copyWith(
          status: CgmStatus.failure, errorMessage: error.message));
    }
  }

  /// Selects a device and loads its recent readings.
  Future<void> selectDevice(String deviceId) async {
    emit(state.copyWith(status: CgmStatus.loading));
    try {
      final readings = await _repository.getGlucoseHistory(
        deviceId: deviceId,
        since: DateTime.now().subtract(const Duration(hours: 24)),
      );
      emit(
        state.copyWith(
          status: CgmStatus.success,
          readings: readings,
          selectedDeviceId: deviceId,
        ),
      );
    } on Failure catch (error) {
      emit(state.copyWith(
          status: CgmStatus.failure, errorMessage: error.message));
    }
  }

  /// Registers/starts connecting a device.
  Future<void> connectDevice(CgmDevice device) async {
    // TODO(cgm): pair through cgm_integrations adapters.
    await _repository.connectCgmDevice(device);
    await load();
  }
}

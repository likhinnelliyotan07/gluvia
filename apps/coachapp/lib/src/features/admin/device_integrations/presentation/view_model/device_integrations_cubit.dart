import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/integrated_device.dart';
import '../../domain/repositories/device_integrations_repository.dart';
import 'device_integrations_state.dart';

/// View model for the device_integrations feature.
class DeviceIntegrationsCubit extends Cubit<DeviceIntegrationsState> {
  /// Creates the cubit.
  DeviceIntegrationsCubit({required DeviceIntegrationsRepository repository})
      : _repository = repository,
        super(const DeviceIntegrationsState());

  final DeviceIntegrationsRepository _repository;

  /// Loads the available IntegratedDevices.
  Future<void> load() async {
    emit(state.copyWith(status: DeviceIntegrationsStatus.loading));
    try {
      final items = await _repository.getIntegratedDevices();
      emit(state.copyWith(
          status: DeviceIntegrationsStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: DeviceIntegrationsStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// RegisterIntegratedDevice.
  Future<void> registerIntegratedDevice(
      IntegratedDevice integratedDevice) async {
    // TODO(device_integrations): emit progress states and reload after mutation.
    await _repository.registerIntegratedDevice(integratedDevice);
  }
}

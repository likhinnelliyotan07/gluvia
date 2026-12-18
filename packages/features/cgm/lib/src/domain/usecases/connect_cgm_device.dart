import 'package:glcore/glcore.dart';

import '../entities/cgm_device.dart';
import '../repositories/cgm_repository.dart';

/// Registers/starts a CGM device connection.
class ConnectCgmDevice extends UseCase<void, CgmDevice> {
  /// Creates the use case.
  ConnectCgmDevice(this._repository);

  final CgmRepository _repository;

  @override
  Future<void> call(CgmDevice device) => _repository.connectCgmDevice(device);
}

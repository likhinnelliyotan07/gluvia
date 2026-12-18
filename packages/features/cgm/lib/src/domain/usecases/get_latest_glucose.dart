import 'package:glcore/glcore.dart';

import '../entities/glucose_reading.dart';
import '../repositories/cgm_repository.dart';

/// Loads the latest glucose reading for a device.
class GetLatestGlucose extends UseCase<GlucoseReading?, String> {
  /// Creates the use case.
  GetLatestGlucose(this._repository);

  final CgmRepository _repository;

  @override
  Future<GlucoseReading?> call(String deviceId) =>
      _repository.getLatestGlucose(deviceId: deviceId);
}

import 'package:glcore/glcore.dart';

import '../entities/glucose_reading.dart';
import '../repositories/cgm_repository.dart';

/// Parameters for [GetGlucoseHistory].
class GlucoseHistoryParams {
  /// Creates the parameters.
  const GlucoseHistoryParams({required this.deviceId, required this.since});

  /// Device to read from.
  final String deviceId;

  /// Inclusive lower bound of the history window.
  final DateTime since;
}

/// Loads glucose history for a device.
class GetGlucoseHistory
    extends UseCase<List<GlucoseReading>, GlucoseHistoryParams> {
  /// Creates the use case.
  GetGlucoseHistory(this._repository);

  final CgmRepository _repository;

  @override
  Future<List<GlucoseReading>> call(GlucoseHistoryParams params) =>
      _repository.getGlucoseHistory(
        deviceId: params.deviceId,
        since: params.since,
      );
}

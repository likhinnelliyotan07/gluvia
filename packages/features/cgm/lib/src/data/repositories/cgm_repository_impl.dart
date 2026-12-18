import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/cgm_device.dart';
import '../../domain/entities/glucose_reading.dart';
import '../../domain/repositories/cgm_repository.dart';
import '../datasources/cgm_local_datasource.dart';
import '../datasources/cgm_remote_datasource.dart';
import '../models/cgm_device_model.dart';

/// Implementation of [CgmRepository].
class CgmRepositoryImpl implements CgmRepository {
  /// Creates the repository.
  CgmRepositoryImpl({
    required CgmRemoteDatasource remote,
    CgmLocalDatasource? local,
  })  : _remote = remote,
        _local = local;

  final CgmRemoteDatasource _remote;
  final CgmLocalDatasource? _local;

  @override
  Future<GlucoseReading?> getLatestGlucose({required String deviceId}) async {
    final readings =
        await getGlucoseHistory(deviceId: deviceId, since: _windowStart());
    return readings.isEmpty ? null : readings.last;
  }

  @override
  Future<List<GlucoseReading>> getGlucoseHistory({
    required String deviceId,
    required DateTime since,
  }) async {
    try {
      final models = await _remote.fetchGlucoseHistory(
        deviceId: deviceId,
        since: since,
      );
      await _local?.cacheGlucoseReadings(deviceId: deviceId, readings: models);
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      final cached = await _local?.cachedGlucoseHistory(deviceId) ?? const [];
      if (cached.isNotEmpty) {
        return cached.map((model) => model.toEntity()).toList();
      }
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<List<CgmDevice>> getDevices() async {
    try {
      final models = await _remote.fetchDevices();
      for (final model in models) {
        await _local?.cacheDevice(model);
      }
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      final cached = await _local?.cachedDevices() ?? const [];
      if (cached.isNotEmpty) {
        return cached.map((model) => model.toEntity()).toList();
      }
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> connectCgmDevice(CgmDevice device) async {
    // TODO(data): pair via cgm_integrations and persist remotely.
    await _local?.cacheDevice(CgmDeviceModel.fromEntity(device));
  }

  DateTime _windowStart() => DateTime.now().subtract(const Duration(hours: 24));
}

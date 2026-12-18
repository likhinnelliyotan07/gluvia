import '../models/cgm_device_model.dart';
import '../models/glucose_reading_model.dart';

/// Local cache contract for CGM data.
abstract class CgmLocalDatasource {
  /// Reads cached readings for [deviceId].
  Future<List<GlucoseReadingModel>> cachedGlucoseHistory(String deviceId);

  /// Caches readings for [deviceId].
  Future<void> cacheGlucoseReadings({
    required String deviceId,
    required List<GlucoseReadingModel> readings,
  });

  /// Reads cached devices.
  Future<List<CgmDeviceModel>> cachedDevices();

  /// Caches a device.
  Future<void> cacheDevice(CgmDeviceModel device);
}

/// In-memory placeholder cache.
///
/// TODO(data): back this with the glstorage local storage service.
class CgmLocalDatasourceImpl implements CgmLocalDatasource {
  final Map<String, List<GlucoseReadingModel>> _readings =
      <String, List<GlucoseReadingModel>>{};
  final Map<String, CgmDeviceModel> _devices = <String, CgmDeviceModel>{};

  @override
  Future<List<GlucoseReadingModel>> cachedGlucoseHistory(String deviceId) =>
      Future.value(_readings[deviceId] ?? const <GlucoseReadingModel>[]);

  @override
  Future<void> cacheGlucoseReadings({
    required String deviceId,
    required List<GlucoseReadingModel> readings,
  }) async =>
      _readings[deviceId] = readings;

  @override
  Future<List<CgmDeviceModel>> cachedDevices() =>
      Future.value(_devices.values.toList(growable: false));

  @override
  Future<void> cacheDevice(CgmDeviceModel device) async =>
      _devices[device.id] = device;
}

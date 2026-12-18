import '../models/cgm_device_model.dart';
import '../models/glucose_reading_model.dart';

/// Remote data source contract for CGM data.
abstract class CgmRemoteDatasource {
  /// Fetches readings for [deviceId] since [since].
  Future<List<GlucoseReadingModel>> fetchGlucoseHistory({
    required String deviceId,
    required DateTime since,
  });

  /// Fetches registered devices.
  Future<List<CgmDeviceModel>> fetchDevices();
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class CgmRemoteDatasourceImpl implements CgmRemoteDatasource {
  /// Creates the datasource.
  const CgmRemoteDatasourceImpl();

  @override
  Future<List<GlucoseReadingModel>> fetchGlucoseHistory({
    required String deviceId,
    required DateTime since,
  }) async {
    // TODO(data): fetch from the remote backend.
    return const <GlucoseReadingModel>[];
  }

  @override
  Future<List<CgmDeviceModel>> fetchDevices() async {
    // TODO(data): fetch from the remote backend.
    return const <CgmDeviceModel>[];
  }
}

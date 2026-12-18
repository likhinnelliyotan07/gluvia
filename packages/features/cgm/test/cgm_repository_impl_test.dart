import 'package:flutter_test/flutter_test.dart';
import 'package:cgm/cgm.dart';

class _FakeCgmRemoteDatasource implements CgmRemoteDatasource {
  @override
  Future<List<GlucoseReadingModel>> fetchGlucoseHistory({
    required String deviceId,
    required DateTime since,
  }) async =>
      <GlucoseReadingModel>[
        GlucoseReadingModel(
          id: 'r-1',
          createdAt: DateTime(2026, 1, 1),
          updatedAt: DateTime(2026, 1, 1),
          valueMgDl: 110,
          recordedAt: DateTime(2026, 1, 1, 8),
          deviceId: deviceId,
        ),
        GlucoseReadingModel(
          id: 'r-2',
          createdAt: DateTime(2026, 1, 1),
          updatedAt: DateTime(2026, 1, 1),
          valueMgDl: 65,
          recordedAt: DateTime(2026, 1, 1, 9),
          deviceId: deviceId,
        ),
      ];

  @override
  Future<List<CgmDeviceModel>> fetchDevices() async => <CgmDeviceModel>[
        CgmDeviceModel(
          id: 'd-1',
          createdAt: DateTime(2026, 1, 1),
          updatedAt: DateTime(2026, 1, 1),
          vendorId: 'dexcom',
          modelName: 'Placeholder G7',
          status: CgmDeviceStatus.connected,
        ),
      ];
}

void main() {
  test('history maps models to entities', () async {
    final repository = CgmRepositoryImpl(
      remote: _FakeCgmRemoteDatasource(),
      local: CgmLocalDatasourceImpl(),
    );
    final readings = await repository.getGlucoseHistory(
      deviceId: 'd-1',
      since: DateTime(2026, 1, 1),
    );
    expect(readings, hasLength(2));
    expect(readings.first.valueMgDl, 110);
    expect(readings.last.range, GlucoseRange.low);
  });

  test('latest reading is the last history entry', () async {
    final repository = CgmRepositoryImpl(
      remote: _FakeCgmRemoteDatasource(),
      local: CgmLocalDatasourceImpl(),
    );
    final latest = await repository.getLatestGlucose(deviceId: 'd-1');
    expect(latest, isNotNull);
    expect(latest!.id, 'r-2');
  });

  test('devices map to entities', () async {
    final repository = CgmRepositoryImpl(
      remote: _FakeCgmRemoteDatasource(),
      local: CgmLocalDatasourceImpl(),
    );
    final devices = await repository.getDevices();
    expect(devices, hasLength(1));
    expect(devices.first.vendorId, 'dexcom');
    expect(devices.first.status, CgmDeviceStatus.connected);
  });
}

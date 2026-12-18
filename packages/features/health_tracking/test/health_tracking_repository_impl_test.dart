import 'package:flutter_test/flutter_test.dart';
import 'package:health_tracking/health_tracking.dart';

class _FakeRemoteDatasource implements HealthTrackingRemoteDatasource {
  @override
  Future<List<HealthMetricModel>> fetchHealthMetrics() async =>
      <HealthMetricModel>[
        HealthMetricModel(
          id: 'a',
          createdAt: DateTime(2026, 1, 1),
          updatedAt: DateTime(2026, 1, 2),
          title: 'First',
        ),
        HealthMetricModel(
          id: 'b',
          createdAt: DateTime(2026, 1, 1),
          updatedAt: DateTime(2026, 1, 3),
          title: 'Second',
          description: 'Details',
        ),
      ];

  @override
  Future<void> recordHealthMetric(HealthMetricModel model) async {}
}

void main() {
  test('repository maps models to entities', () async {
    final repository = HealthTrackingRepositoryImpl(
      remote: _FakeRemoteDatasource(),
      local: HealthTrackingLocalDatasourceImpl(),
    );
    final items = await repository.getHealthMetrics();
    expect(items, hasLength(2));
    expect(items.first, isA<HealthMetric>());
    expect(items.first.title, 'First');
  });

  test('cubit load reaches the success state', () async {
    final cubit = HealthTrackingCubit(
      repository: HealthTrackingRepositoryImpl(
        remote: _FakeRemoteDatasource(),
        local: HealthTrackingLocalDatasourceImpl(),
      ),
    );
    await cubit.load();
    expect(cubit.state.status, HealthTrackingStatus.success);
    expect(cubit.state.items, hasLength(2));
    await cubit.close();
  });
}

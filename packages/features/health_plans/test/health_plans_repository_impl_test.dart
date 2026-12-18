import 'package:flutter_test/flutter_test.dart';
import 'package:health_plans/health_plans.dart';

class _FakeRemoteDatasource implements HealthPlansRemoteDatasource {
  @override
  Future<List<HealthPlanModel>> fetchHealthPlans() async => <HealthPlanModel>[
        HealthPlanModel(
          id: 'a',
          createdAt: DateTime(2026, 1, 1),
          updatedAt: DateTime(2026, 1, 2),
          title: 'First',
        ),
        HealthPlanModel(
          id: 'b',
          createdAt: DateTime(2026, 1, 1),
          updatedAt: DateTime(2026, 1, 3),
          title: 'Second',
          description: 'Details',
        ),
      ];

  @override
  Future<void> createHealthPlan(HealthPlanModel model) async {}
}

void main() {
  test('repository maps models to entities', () async {
    final repository = HealthPlansRepositoryImpl(
      remote: _FakeRemoteDatasource(),
      local: HealthPlansLocalDatasourceImpl(),
    );
    final items = await repository.getHealthPlans();
    expect(items, hasLength(2));
    expect(items.first, isA<HealthPlan>());
    expect(items.first.title, 'First');
  });

  test('cubit load reaches the success state', () async {
    final cubit = HealthPlansCubit(
      repository: HealthPlansRepositoryImpl(
        remote: _FakeRemoteDatasource(),
        local: HealthPlansLocalDatasourceImpl(),
      ),
    );
    await cubit.load();
    expect(cubit.state.status, HealthPlansStatus.success);
    expect(cubit.state.items, hasLength(2));
    await cubit.close();
  });
}

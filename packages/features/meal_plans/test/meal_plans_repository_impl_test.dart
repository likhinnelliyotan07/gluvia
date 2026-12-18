import 'package:flutter_test/flutter_test.dart';
import 'package:meal_plans/meal_plans.dart';

class _FakeRemoteDatasource implements MealPlansRemoteDatasource {
  @override
  Future<List<MealPlanModel>> fetchMealPlans() async => <MealPlanModel>[
        MealPlanModel(
          id: 'a',
          createdAt: DateTime(2026, 1, 1),
          updatedAt: DateTime(2026, 1, 2),
          title: 'First',
        ),
        MealPlanModel(
          id: 'b',
          createdAt: DateTime(2026, 1, 1),
          updatedAt: DateTime(2026, 1, 3),
          title: 'Second',
          description: 'Details',
        ),
      ];

  @override
  Future<void> createMealPlan(MealPlanModel model) async {}
}

void main() {
  test('repository maps models to entities', () async {
    final repository = MealPlansRepositoryImpl(
      remote: _FakeRemoteDatasource(),
      local: MealPlansLocalDatasourceImpl(),
    );
    final items = await repository.getMealPlans();
    expect(items, hasLength(2));
    expect(items.first, isA<MealPlan>());
    expect(items.first.title, 'First');
  });

  test('cubit load reaches the success state', () async {
    final cubit = MealPlansCubit(
      repository: MealPlansRepositoryImpl(
        remote: _FakeRemoteDatasource(),
        local: MealPlansLocalDatasourceImpl(),
      ),
    );
    await cubit.load();
    expect(cubit.state.status, MealPlansStatus.success);
    expect(cubit.state.items, hasLength(2));
    await cubit.close();
  });
}

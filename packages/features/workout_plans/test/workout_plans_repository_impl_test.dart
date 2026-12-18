import 'package:flutter_test/flutter_test.dart';
import 'package:workout_plans/workout_plans.dart';

class _FakeRemoteDatasource implements WorkoutPlansRemoteDatasource {
  @override
  Future<List<WorkoutPlanModel>> fetchWorkoutPlans() async =>
      <WorkoutPlanModel>[
        WorkoutPlanModel(
          id: 'a',
          createdAt: DateTime(2026, 1, 1),
          updatedAt: DateTime(2026, 1, 2),
          title: 'First',
        ),
        WorkoutPlanModel(
          id: 'b',
          createdAt: DateTime(2026, 1, 1),
          updatedAt: DateTime(2026, 1, 3),
          title: 'Second',
          description: 'Details',
        ),
      ];

  @override
  Future<void> createWorkoutPlan(WorkoutPlanModel model) async {}
}

void main() {
  test('repository maps models to entities', () async {
    final repository = WorkoutPlansRepositoryImpl(
      remote: _FakeRemoteDatasource(),
      local: WorkoutPlansLocalDatasourceImpl(),
    );
    final items = await repository.getWorkoutPlans();
    expect(items, hasLength(2));
    expect(items.first, isA<WorkoutPlan>());
    expect(items.first.title, 'First');
  });

  test('cubit load reaches the success state', () async {
    final cubit = WorkoutPlansCubit(
      repository: WorkoutPlansRepositoryImpl(
        remote: _FakeRemoteDatasource(),
        local: WorkoutPlansLocalDatasourceImpl(),
      ),
    );
    await cubit.load();
    expect(cubit.state.status, WorkoutPlansStatus.success);
    expect(cubit.state.items, hasLength(2));
    await cubit.close();
  });
}

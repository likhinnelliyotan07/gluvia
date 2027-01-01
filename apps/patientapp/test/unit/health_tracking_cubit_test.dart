import 'package:flutter_test/flutter_test.dart';
import 'package:glcore/glcore.dart';
import 'package:patientapp/src/features/health_tracking/health_tracking.dart';

class _FakeHealthTrackingRepository implements HealthTrackingRepository {
  final Map<String, double> saved = <String, double>{};
  DailyMetricsSnapshot snapshot = const DailyMetricsSnapshot();
  bool shouldFail = false;

  @override
  Future<DailyMetricsSnapshot> getRecentMetrics({int days = 30}) async {
    if (shouldFail) {
      throw const NetworkFailure(message: 'metrics unavailable');
    }
    return snapshot;
  }

  @override
  Future<void> upsertDailyMetric({
    required MetricType type,
    required DateTime date,
    required double value,
  }) async {
    if (shouldFail) {
      throw const NetworkFailure(message: 'save failed');
    }
    saved['${type.wireName}:${date.toIso8601String().split('T').first}'] = value;
  }
}

void main() {
  late _FakeHealthTrackingRepository repository;
  late HealthTrackingCubit cubit;

  setUp(() {
    repository = _FakeHealthTrackingRepository();
    cubit = HealthTrackingCubit(repository: repository);
  });

  tearDown(() => cubit.close());

  DateTime today() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  test('load maps failures to the failure status', () async {
    repository.shouldFail = true;
    await cubit.load();
    expect(cubit.state.status, HealthTrackingStatus.failure);
    expect(cubit.state.errorMessage, 'metrics unavailable');
  });

  test('logWater accumulates today total and persists it', () async {
    await cubit
      ..logWater(250);
    await cubit.logWater(250);
    expect(cubit.state.snapshot.todayValue(MetricType.waterMl), 500);
    expect(
      repository.saved['water_ml:${today().toIso8601String().split('T').first}'],
      500,
    );
    expect(cubit.state.status, HealthTrackingStatus.success);
  });

  test('removeWater never goes below zero', () async {
    await cubit.logWater(250);
    await cubit.removeWater(500);
    expect(cubit.state.snapshot.todayValue(MetricType.waterMl), 0);
  });

  test('setWaterGlasses sets an absolute total', () async {
    await cubit.logWater(1000);
    await cubit.setWaterGlasses(2);
    expect(cubit.state.snapshot.todayValue(MetricType.waterMl), 500);
  });

  test('logWeight replaces today value and records history', () async {
    repository.snapshot = DailyMetricsSnapshot(
      metrics: [
        DailyMetric(
          type: MetricType.weightKg,
          date: DateTime.now().subtract(const Duration(days: 1)),
          value: 72,
        ),
      ],
    );
    await cubit.load();
    await cubit.logWeight(70.5);
    expect(cubit.state.snapshot.todayValue(MetricType.weightKg), 70.5);
    expect(cubit.state.snapshot.latestValue(MetricType.weightKg), 70.5);
  });

  test('logActivity accumulates steps and minutes', () async {
    await cubit.logActivity(minutes: 20, steps: 1500);
    await cubit.logActivity(steps: 500);
    expect(cubit.state.snapshot.todayValue(MetricType.steps), 2000);
    expect(cubit.state.snapshot.todayValue(MetricType.activityMinutes), 20);
  });

  test('save failures surface an inline error', () async {
    repository.shouldFail = true;
    await cubit.logWater(250);
    expect(cubit.state.status, HealthTrackingStatus.success);
    expect(cubit.state.errorMessage, 'save failed');
  });
}

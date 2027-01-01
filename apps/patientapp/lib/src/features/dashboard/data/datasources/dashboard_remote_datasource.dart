import 'package:glnetwork/glnetwork.dart';
import 'package:supabase_integration/supabase_integration.dart';

import '../../domain/entities/patient_home_summary.dart';
import '../../domain/services/nutrition_target_calculator.dart';
import '../models/dashboard_metric_model.dart';

/// Remote data source contract for the dashboard / patient home feature.
abstract class DashboardRemoteDatasource {
  /// Fetches legacy dashboard metrics.
  Future<List<DashboardMetricModel>> fetchDashboardMetrics();

  /// Fetches the exact patient home summary from Supabase.
  Future<PatientHomeSummary> fetchPatientHomeSummary();

  /// Logs a food entry into `public.diet_logs`.
  Future<void> addDietLog({
    required FoodItem food,
    required String mealType,
    required double servings,
  });

  /// Deletes a logged food entry from `public.diet_logs`.
  Future<void> deleteDietLog(String logId);

  /// Updates current weight, target weight, and activity level on `public.patients`.
  Future<void> updateWeightTarget({
    required double weightKg,
    required double targetWeightKg,
    required String activityLevel,
  });

  /// Logs a blood glucose reading into `public.glucose_readings`.
  Future<void> logGlucoseReading({
    required double valueMgDl,
    required String readingType,
  });
}

/// Supabase-backed implementation routed through [SupabaseTableGateway].
class DashboardRemoteDatasourceImpl implements DashboardRemoteDatasource {
  /// Creates the datasource.
  const DashboardRemoteDatasourceImpl({SupabaseTableGateway? gateway})
      : _gateway = gateway;

  final SupabaseTableGateway? _gateway;

  SupabaseTableGateway get _requireGateway {
    final gateway = _gateway;
    if (gateway == null) {
      throw const NetworkException('Supabase is not configured.');
    }
    return gateway;
  }

  @override
  Future<List<DashboardMetricModel>> fetchDashboardMetrics() async =>
      const <DashboardMetricModel>[];

  @override
  Future<PatientHomeSummary> fetchPatientHomeSummary() async {
    final gateway = _requireGateway;
    final userId = gateway.currentUserId;
    if (userId == null) {
      throw const NetworkException('Sign in to load your health summary.');
    }

    final userRows = await gateway.selectWhere(
      'users',
      matchColumn: 'id',
      matchValue: userId,
    );
    final patientRows = await gateway.selectWhere(
      'patients',
      matchColumn: 'id',
      matchValue: userId,
    );
    final foodRows = await gateway.selectAll('foods', orderBy: 'name');
    final logRows = await gateway.selectWhere(
      'diet_logs',
      matchColumn: 'patient_id',
      matchValue: userId,
      orderBy: 'logged_at',
      ascending: false,
    );
    final glucoseRows = await gateway.selectWhere(
      'glucose_readings',
      matchColumn: 'patient_id',
      matchValue: userId,
      orderBy: 'recorded_at',
      ascending: false,
    );

    final userRow = userRows.firstOrNull ?? const <String, dynamic>{};
    final patientRow = patientRows.firstOrNull ?? const <String, dynamic>{};

    final fullName = (userRow['full_name'] as String?)?.trim();
    final weightKg = (patientRow['weight_kg'] as num?)?.toDouble();
    final targetWeightKg = (patientRow['target_weight_kg'] as num?)?.toDouble();
    final heightCm = (patientRow['height_cm'] as num?)?.toDouble();
    final age = (patientRow['age'] as num?)?.toInt();
    final gender = patientRow['gender'] as String?;
    final activityLevel =
        (patientRow['activity_level'] as String?) ?? 'moderate';

    final targets = NutritionTargetCalculator.calculate(
      weightKg: weightKg,
      targetWeightKg: targetWeightKg,
      heightCm: heightCm,
      age: age,
      gender: gender,
      activityLevel: activityLevel,
    );

    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);
    final todayLogs = logRows
        .map(_mapDietLog)
        .where((entry) => !entry.loggedAt.toLocal().isBefore(todayStart))
        .toList();

    final foodsCatalog = foodRows
        .where((row) => row['is_active'] != false)
        .map(_mapFoodItem)
        .toList();

    final latestGlucose = glucoseRows.firstOrNull;
    final recentGlucoseValues = glucoseRows
        .take(10)
        .map((row) => (row['value_mg_dl'] as num).toDouble())
        .toList()
        .reversed
        .toList();
    return PatientHomeSummary(
      fullName: (fullName != null && fullName.isNotEmpty)
          ? fullName
          : (userRow['email'] as String?) ?? '',
      avatarUrl: patientRow['avatar_url'] as String?,
      weightKg: weightKg,
      targetWeightKg: targetWeightKg,
      heightCm: heightCm,
      age: age,
      activityLevel: activityLevel,
      targets: targets,
      todayLogs: todayLogs,
      foodsCatalog: foodsCatalog,
      latestGlucoseMgDl: (latestGlucose?['value_mg_dl'] as num?)?.toDouble(),
      latestGlucoseType: latestGlucose?['reading_type'] as String?,
      latestGlucoseAt: latestGlucose?['recorded_at'] == null
          ? null
          : DateTime.tryParse(latestGlucose!['recorded_at'] as String),
      recentGlucoseValues: recentGlucoseValues,
      targetGlucoseMin:
          (patientRow['target_glucose_min'] as num?)?.toInt() ?? 70,
      targetGlucoseMax:
          (patientRow['target_glucose_max'] as num?)?.toInt() ?? 140,
    );
  }

  @override
  Future<void> addDietLog({
    required FoodItem food,
    required String mealType,
    required double servings,
  }) async {
    final gateway = _requireGateway;
    final userId = gateway.currentUserId;
    if (userId == null) {
      throw const NetworkException('Sign in to log food.');
    }
    await gateway.insert('diet_logs', [
      {
        'patient_id': userId,
        'food_id': food.id,
        'food_name': food.name,
        'meal_type': mealType,
        'servings': servings,
        'calories': double.parse((food.calories * servings).toStringAsFixed(1)),
        'carbs_g': double.parse((food.carbsG * servings).toStringAsFixed(1)),
        'protein_g':
            double.parse((food.proteinG * servings).toStringAsFixed(1)),
        'fat_g': double.parse((food.fatG * servings).toStringAsFixed(1)),
        'logged_at': DateTime.now().toIso8601String(),
      },
    ]);
  }

  @override
  Future<void> deleteDietLog(String logId) => _requireGateway.deleteWhere(
        'diet_logs',
        matchColumn: 'id',
        matchValue: logId,
      );

  @override
  Future<void> updateWeightTarget({
    required double weightKg,
    required double targetWeightKg,
    required String activityLevel,
  }) async {
    final gateway = _requireGateway;
    final userId = gateway.currentUserId;
    if (userId == null) {
      throw const NetworkException('Sign in to update weight target.');
    }
    await gateway.update(
      'patients',
      {
        'weight_kg': weightKg,
        'target_weight_kg': targetWeightKg,
        'activity_level': activityLevel,
      },
      matchColumn: 'id',
      matchValue: userId,
    );
  }

  @override
  Future<void> logGlucoseReading({
    required double valueMgDl,
    required String readingType,
  }) async {
    final gateway = _requireGateway;
    final userId = gateway.currentUserId;
    if (userId == null) {
      throw const NetworkException('Sign in to log glucose.');
    }
    await gateway.insert('glucose_readings', [
      {
        'patient_id': userId,
        'value_mg_dl': valueMgDl,
        'reading_type': readingType,
        'recorded_at': DateTime.now().toIso8601String(),
      },
    ]);
  }

  FoodItem _mapFoodItem(Map<String, dynamic> row) => FoodItem(
        id: row['id'] as String,
        name: row['name'] as String,
        category: (row['category'] as String?) ?? 'general',
        servingLabel: (row['serving_label'] as String?) ?? '1 serving',
        calories: (row['calories'] as num).toDouble(),
        carbsG: (row['carbs_g'] as num?)?.toDouble() ?? 0,
        proteinG: (row['protein_g'] as num?)?.toDouble() ?? 0,
        fatG: (row['fat_g'] as num?)?.toDouble() ?? 0,
        glycemicIndex: (row['glycemic_index'] as num?)?.toInt(),
        preparationMethod: (row['preparation_method'] as String?)?.trim(),
      );

  DietLogEntry _mapDietLog(Map<String, dynamic> row) => DietLogEntry(
        id: row['id'] as String,
        foodName: row['food_name'] as String,
        mealType: row['meal_type'] as String,
        servings: (row['servings'] as num?)?.toDouble() ?? 1,
        calories: (row['calories'] as num).toDouble(),
        carbsG: (row['carbs_g'] as num?)?.toDouble() ?? 0,
        proteinG: (row['protein_g'] as num?)?.toDouble() ?? 0,
        fatG: (row['fat_g'] as num?)?.toDouble() ?? 0,
        loggedAt: DateTime.parse(row['logged_at'] as String),
      );
}

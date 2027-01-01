import 'package:equatable/equatable.dart';

/// Food catalog item from `public.foods`.
class FoodItem extends Equatable {
  /// Creates a [FoodItem].
  const FoodItem({
    required this.id,
    required this.name,
    required this.category,
    required this.servingLabel,
    required this.calories,
    required this.carbsG,
    required this.proteinG,
    required this.fatG,
    this.glycemicIndex,
    this.preparationMethod,
  });

  final String id;
  final String name;
  final String category;
  final String servingLabel;
  final double calories;
  final double carbsG;
  final double proteinG;
  final double fatG;
  final int? glycemicIndex;

  /// How the food is prepared, from the catalog.
  final String? preparationMethod;

  @override
  List<Object?> get props => [
        id,
        name,
        category,
        servingLabel,
        calories,
        carbsG,
        proteinG,
        fatG,
        glycemicIndex,
        preparationMethod,
      ];
}

/// Logged food entry from `public.diet_logs`.
class DietLogEntry extends Equatable {
  /// Creates a [DietLogEntry].
  const DietLogEntry({
    required this.id,
    required this.foodName,
    required this.mealType,
    required this.servings,
    required this.calories,
    required this.carbsG,
    required this.proteinG,
    required this.fatG,
    required this.loggedAt,
  });

  final String id;
  final String foodName;
  final String mealType;
  final double servings;
  final double calories;
  final double carbsG;
  final double proteinG;
  final double fatG;
  final DateTime loggedAt;

  @override
  List<Object?> get props => [
        id,
        foodName,
        mealType,
        servings,
        calories,
        carbsG,
        proteinG,
        fatG,
        loggedAt,
      ];
}

/// Calculated daily nutrition targets based on patient weight & target weight.
class NutritionTargets extends Equatable {
  /// Creates [NutritionTargets].
  const NutritionTargets({
    required this.targetCalories,
    required this.targetCarbsG,
    required this.targetProteinG,
    required this.targetFatG,
    required this.hasWeightTarget,
  });

  /// Empty targets when weight is not yet set.
  static const NutritionTargets empty = NutritionTargets(
    targetCalories: 0,
    targetCarbsG: 0,
    targetProteinG: 0,
    targetFatG: 0,
    hasWeightTarget: false,
  );

  final double targetCalories;
  final double targetCarbsG;
  final double targetProteinG;
  final double targetFatG;
  final bool hasWeightTarget;

  @override
  List<Object?> get props => [
        targetCalories,
        targetCarbsG,
        targetProteinG,
        targetFatG,
        hasWeightTarget,
      ];
}

/// Exact patient home summary computed from Supabase data.
class PatientHomeSummary extends Equatable {
  /// Creates a [PatientHomeSummary].
  const PatientHomeSummary({
    required this.fullName,
    this.avatarUrl,
    this.weightKg,
    this.targetWeightKg,
    this.heightCm,
    this.age,
    this.activityLevel = 'moderate',
    required this.targets,
    required this.todayLogs,
    required this.foodsCatalog,
    this.latestGlucoseMgDl,
    this.latestGlucoseType,
    this.latestGlucoseAt,
    this.recentGlucoseValues = const <double>[],
    this.targetGlucoseMin = 70,
    this.targetGlucoseMax = 140,
  });

  final String fullName;
  final String? avatarUrl;
  final double? weightKg;
  final double? targetWeightKg;
  final double? heightCm;
  final int? age;
  final String activityLevel;
  final NutritionTargets targets;
  final List<DietLogEntry> todayLogs;
  final List<FoodItem> foodsCatalog;
  final double? latestGlucoseMgDl;
  final String? latestGlucoseType;
  final DateTime? latestGlucoseAt;
  final List<double> recentGlucoseValues;
  final int targetGlucoseMin;
  final int targetGlucoseMax;

  /// Exact time-in-range percentage from [recentGlucoseValues].
  int? get timeInRangePercent {
    if (recentGlucoseValues.isEmpty) return null;
    final inRange = recentGlucoseValues
        .where((v) => v >= targetGlucoseMin && v <= targetGlucoseMax)
        .length;
    return ((inRange / recentGlucoseValues.length) * 100).round();
  }

  /// Exact calories consumed today from [todayLogs].
  double get consumedCalories =>
      todayLogs.fold(0, (sum, item) => sum + item.calories);

  /// Exact carbs consumed today (g).
  double get consumedCarbsG =>
      todayLogs.fold(0, (sum, item) => sum + item.carbsG);

  /// Exact protein consumed today (g).
  double get consumedProteinG =>
      todayLogs.fold(0, (sum, item) => sum + item.proteinG);

  /// Exact fat consumed today (g).
  double get consumedFatG => todayLogs.fold(0, (sum, item) => sum + item.fatG);

  /// Remaining calories for today.
  double get remainingCalories => targets.targetCalories - consumedCalories;

  @override
  List<Object?> get props => [
        fullName,
        avatarUrl,
        weightKg,
        targetWeightKg,
        heightCm,
        age,
        activityLevel,
        targets,
        todayLogs,
        foodsCatalog,
        latestGlucoseMgDl,
        latestGlucoseType,
        latestGlucoseAt,
        recentGlucoseValues,
        targetGlucoseMin,
        targetGlucoseMax,
      ];
}

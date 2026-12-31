import '../entities/patient_home_summary.dart';

/// Calculates exact daily calorie & macro targets from patient weight,
/// target weight, height, age, gender, and activity level.
abstract final class NutritionTargetCalculator {
  /// Computes [NutritionTargets] using Mifflin-St Jeor BMR + activity factor
  /// + target weight goal adjustment.
  static NutritionTargets calculate({
    required double? weightKg,
    required double? targetWeightKg,
    double? heightCm,
    int? age,
    String? gender,
    String activityLevel = 'moderate',
  }) {
    if (weightKg == null || weightKg <= 0) {
      return NutritionTargets.empty;
    }

    final effectiveHeight =
        (heightCm != null && heightCm > 0) ? heightCm : 165.0;
    final effectiveAge = (age != null && age > 0) ? age : 30;
    final genderOffset = gender == 'female' ? -161.0 : 5.0;

    final bmr = (10.0 * weightKg) +
        (6.25 * effectiveHeight) -
        (5.0 * effectiveAge) +
        genderOffset;
    final multiplier = _activityMultiplier(activityLevel);
    var targetCalories = bmr * multiplier;

    if (targetWeightKg != null && targetWeightKg > 0) {
      final delta = targetWeightKg - weightKg;
      if (delta < -0.5) {
        targetCalories = (targetCalories - 400).clamp(1200, 4500);
      } else if (delta > 0.5) {
        targetCalories = (targetCalories + 300).clamp(1200, 4500);
      }
    }

    final roundedCalories = targetCalories.roundToDouble();
    final carbsG = (roundedCalories * 0.45 / 4).roundToDouble();
    final proteinG = (roundedCalories * 0.25 / 4).roundToDouble();
    final fatG = (roundedCalories * 0.30 / 9).roundToDouble();

    return NutritionTargets(
      targetCalories: roundedCalories,
      targetCarbsG: carbsG,
      targetProteinG: proteinG,
      targetFatG: fatG,
      hasWeightTarget: targetWeightKg != null && targetWeightKg > 0,
    );
  }

  static double _activityMultiplier(String level) => switch (level) {
        'sedentary' => 1.2,
        'light' => 1.375,
        'active' => 1.725,
        _ => 1.55,
      };
}

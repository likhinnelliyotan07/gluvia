import 'package:flutter_test/flutter_test.dart';
import 'package:patientapp/src/features/dashboard/dashboard.dart';

void main() {
  group('NutritionTargetCalculator', () {
    test('returns empty targets when weight is missing', () {
      final result = NutritionTargetCalculator.calculate(
        weightKg: null,
        targetWeightKg: 65,
      );
      expect(result.hasWeightTarget, isFalse);
      expect(result.targetCalories, 0);
    });

    test('applies calorie deficit when targetWeight < weight', () {
      final maintain = NutritionTargetCalculator.calculate(
        weightKg: 80,
        targetWeightKg: 80,
        heightCm: 175,
        age: 30,
        activityLevel: 'moderate',
      );
      final lose = NutritionTargetCalculator.calculate(
        weightKg: 80,
        targetWeightKg: 72,
        heightCm: 175,
        age: 30,
        activityLevel: 'moderate',
      );
      expect(lose.hasWeightTarget, isTrue);
      expect(lose.targetCalories, maintain.targetCalories - 400);
      expect(lose.targetCarbsG, greaterThan(0));
      expect(lose.targetProteinG, greaterThan(0));
      expect(lose.targetFatG, greaterThan(0));
    });
  });

  group('PatientHomeSummary', () {
    test('computes exact consumed totals from todayLogs', () {
      final summary = PatientHomeSummary(
        fullName: 'Test User',
        weightKg: 75,
        targetWeightKg: 70,
        targets: const NutritionTargets(
          targetCalories: 2000,
          targetCarbsG: 225,
          targetProteinG: 125,
          targetFatG: 67,
          hasWeightTarget: true,
        ),
        todayLogs: [
          DietLogEntry(
            id: '1',
            foodName: 'Oatmeal',
            mealType: 'breakfast',
            servings: 1,
            calories: 150,
            carbsG: 27,
            proteinG: 5,
            fatG: 3,
            loggedAt: DateTime(2026, 12, 31, 8),
          ),
          DietLogEntry(
            id: '2',
            foodName: 'Boiled Egg',
            mealType: 'breakfast',
            servings: 2,
            calories: 156,
            carbsG: 1.2,
            proteinG: 12.6,
            fatG: 10.6,
            loggedAt: DateTime(2026, 12, 31, 8, 5),
          ),
        ],
        foodsCatalog: const [],
      );

      expect(summary.consumedCalories, 306);
      expect(summary.remainingCalories, 1694);
      expect(summary.consumedCarbsG, closeTo(28.2, 0.01));
      expect(summary.consumedProteinG, closeTo(17.6, 0.01));
      expect(summary.consumedFatG, closeTo(13.6, 0.01));
    });
  });
}

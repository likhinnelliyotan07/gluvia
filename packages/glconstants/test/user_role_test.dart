import 'package:flutter_test/flutter_test.dart';
import 'package:glconstants/glconstants.dart';

void main() {
  test('fromWireName resolves known roles', () {
    expect(UserRole.fromWireName('doctor'), UserRole.doctor);
    expect(UserRole.fromWireName('diet_coach'), UserRole.dietCoach);
  });

  test('fromWireName falls back to patient', () {
    expect(UserRole.fromWireName('unknown'), UserRole.patient);
  });

  test('isCoach covers coach specializations only', () {
    expect(UserRole.healthCoach.isCoach, isTrue);
    expect(UserRole.dietCoach.isCoach, isTrue);
    expect(UserRole.fitnessCoach.isCoach, isTrue);
    expect(UserRole.patient.isCoach, isFalse);
    expect(UserRole.doctor.isCoach, isFalse);
    expect(UserRole.superAdmin.isCoach, isFalse);
  });

  test('AppEnvironment.fromName defaults to dev', () {
    expect(AppEnvironment.fromName('nope'), AppEnvironment.dev);
    expect(AppEnvironment.fromName('prod'), AppEnvironment.prod);
  });
}

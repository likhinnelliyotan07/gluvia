/// Roles supported across Gluvia products.
enum UserRole {
  /// End patient using Gluvia Connect.
  patient('patient'),

  /// Clinician using Gluvia Clinical.
  doctor('doctor'),

  /// Platform administrator using Gluvia Care.
  superAdmin('super_admin'),

  /// Health coach using Gluvia Care.
  healthCoach('health_coach'),

  /// Diet coach using Gluvia Care.
  dietCoach('diet_coach'),

  /// Fitness coach using Gluvia Care.
  fitnessCoach('fitness_coach');

  const UserRole(this.wireName);

  /// Stable name used on the wire / in storage.
  final String wireName;

  /// Resolves a [wireName] to a role, defaulting to [UserRole.patient].
  static UserRole fromWireName(String name) => UserRole.values.firstWhere(
        (role) => role.wireName == name,
        orElse: () => UserRole.patient,
      );

  /// Whether this role is any coach specialization.
  bool get isCoach =>
      this == UserRole.healthCoach ||
      this == UserRole.dietCoach ||
      this == UserRole.fitnessCoach;
}

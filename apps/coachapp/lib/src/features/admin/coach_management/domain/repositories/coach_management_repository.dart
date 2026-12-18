import '../entities/managed_coach.dart';

/// Contract for the coach_management repository.
abstract class CoachManagementRepository {
  /// Loads the available ManagedCoaches.
  Future<List<ManagedCoach>> getManagedCoaches();

  /// UpdateManagedCoach.
  Future<void> updateManagedCoach(ManagedCoach managedCoach);
}

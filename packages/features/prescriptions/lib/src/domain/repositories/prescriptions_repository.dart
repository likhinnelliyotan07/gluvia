import '../entities/prescription.dart';

/// Contract for the prescriptions repository.
abstract class PrescriptionsRepository {
  /// Loads the available Prescriptions.
  Future<List<Prescription>> getPrescriptions();

  /// IssuePrescription.
  Future<void> issuePrescription(Prescription prescription);
}

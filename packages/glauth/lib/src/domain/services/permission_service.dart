import 'package:glconstants/glconstants.dart';

/// Capability-based permissions.
enum UserPermission {
  /// Read the signed-in patient's own health data.
  readOwnHealthData,

  /// Read patient records (care team members).
  readPatientRecords,

  /// Write clinical records.
  writeClinicalRecords,

  /// Issue prescriptions.
  issuePrescriptions,

  /// Manage platform users.
  manageUsers,

  /// Assign coaches to patients.
  assignCoaches,

  /// View the audit log.
  viewAuditLog,

  /// Exchange messages with patients.
  messagePatients,

  /// Conduct video consultations.
  conductVideoConsultations,
}

/// Contract resolving permissions for a [UserRole].
///
/// The server remains the authority; this mapping only drives UI
/// affordances.
abstract class PermissionService {
  /// The permission set for [role].
  Set<UserPermission> permissionsFor(UserRole role);
}

/// Role-to-permission mapping placeholder.
class RolePermissionService implements PermissionService {
  /// Creates the role permission service.
  const RolePermissionService();

  @override
  Set<UserPermission> permissionsFor(UserRole role) => switch (role) {
        UserRole.patient => const {
            UserPermission.readOwnHealthData,
            UserPermission.messagePatients,
            UserPermission.conductVideoConsultations,
          },
        UserRole.doctor => const {
            UserPermission.readPatientRecords,
            UserPermission.writeClinicalRecords,
            UserPermission.issuePrescriptions,
            UserPermission.messagePatients,
            UserPermission.conductVideoConsultations,
          },
        UserRole.superAdmin => UserPermission.values.toSet(),
        UserRole.healthCoach ||
        UserRole.dietCoach ||
        UserRole.fitnessCoach =>
          const {
            UserPermission.readPatientRecords,
            UserPermission.messagePatients,
            UserPermission.conductVideoConsultations,
          },
      };
}

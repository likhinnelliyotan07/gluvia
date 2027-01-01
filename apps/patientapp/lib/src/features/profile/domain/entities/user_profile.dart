import 'package:equatable/equatable.dart';

/// The signed-in patient's profile, merged from `users` and `patients`.
class UserProfile extends Equatable {
  /// Creates the profile.
  const UserProfile({
    required this.id,
    required this.email,
    this.fullName,
    this.role,
    this.dateOfBirth,
    this.gender,
    this.phone,
    this.emergencyContactName,
    this.emergencyContactPhone,
    this.heightCm,
    this.weightKg,
    this.targetWeightKg,
    this.activityLevel,
    this.bloodGroup,
    this.avatarUrl,
    this.createdAt,
    this.updatedAt,
  });

  /// Auth/user id.
  final String id;

  /// Account email.
  final String email;

  /// Display name.
  final String? fullName;

  /// Platform role wire name (e.g. `patient`).
  final String? role;

  /// Date of birth.
  final DateTime? dateOfBirth;

  /// Gender wire name.
  final String? gender;

  /// Contact phone number.
  final String? phone;

  /// Emergency contact name.
  final String? emergencyContactName;

  /// Emergency contact phone number.
  final String? emergencyContactPhone;

  /// Height in centimeters.
  final double? heightCm;

  /// Weight in kilograms.
  final double? weightKg;

  /// Target weight in kilograms.
  final double? targetWeightKg;

  /// Activity level (e.g. `moderate`).
  final String? activityLevel;

  /// Blood group (e.g. `A+`).
  final String? bloodGroup;

  /// Optional avatar URL.
  final String? avatarUrl;

  /// When the user record was created.
  final DateTime? createdAt;

  /// When the user record was last updated.
  final DateTime? updatedAt;

  /// Initials for avatar fallback.
  String get initials {
    final source =
        (fullName?.trim().isNotEmpty ?? false) ? fullName!.trim() : email;
    final parts = source.split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
    if (parts.isEmpty) {
      return '?';
    }
    if (parts.length == 1) {
      return String.fromCharCode(parts.first.runes.first).toUpperCase();
    }
    final first = String.fromCharCode(parts.first.runes.first);
    final last = String.fromCharCode(parts.last.runes.first);
    return (first + last).toUpperCase();
  }

  /// Returns a copy with the provided fields replaced.
  UserProfile copyWith({
    String? fullName,
    DateTime? dateOfBirth,
    String? gender,
    String? phone,
    String? emergencyContactName,
    String? emergencyContactPhone,
    double? heightCm,
    double? weightKg,
    double? targetWeightKg,
    String? activityLevel,
    String? bloodGroup,
    String? avatarUrl,
  }) =>
      UserProfile(
        id: id,
        email: email,
        fullName: fullName ?? this.fullName,
        role: role,
        dateOfBirth: dateOfBirth ?? this.dateOfBirth,
        gender: gender ?? this.gender,
        phone: phone ?? this.phone,
        emergencyContactName: emergencyContactName ?? this.emergencyContactName,
        emergencyContactPhone:
            emergencyContactPhone ?? this.emergencyContactPhone,
        heightCm: heightCm ?? this.heightCm,
        weightKg: weightKg ?? this.weightKg,
        targetWeightKg: targetWeightKg ?? this.targetWeightKg,
        activityLevel: activityLevel ?? this.activityLevel,
        bloodGroup: bloodGroup ?? this.bloodGroup,
        avatarUrl: avatarUrl ?? this.avatarUrl,
        createdAt: createdAt,
        updatedAt: updatedAt,
      );

  @override
  List<Object?> get props => [
        id,
        email,
        fullName,
        role,
        dateOfBirth,
        gender,
        phone,
        emergencyContactName,
        emergencyContactPhone,
        heightCm,
        weightKg,
        targetWeightKg,
        activityLevel,
        bloodGroup,
        avatarUrl,
        createdAt,
        updatedAt,
      ];
}

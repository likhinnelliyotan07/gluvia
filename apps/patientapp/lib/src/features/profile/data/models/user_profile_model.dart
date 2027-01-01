import 'package:glcore/glcore.dart';

import '../../domain/entities/user_profile.dart';

/// Data model for [UserProfile], merged from the `users` and `patients`
/// tables.
class UserProfileModel extends BaseModel<UserProfile> {
  /// Creates the model.
  const UserProfileModel({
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

  /// Deserializes from a merged `users` + `patients` row.
  factory UserProfileModel.fromJson(Map<String, dynamic> json) =>
      UserProfileModel(
        id: json['id'] as String,
        email: json['email'] as String? ?? '',
        fullName: _trimOrNull(json['full_name']),
        role: _trimOrNull(json['role']),
        dateOfBirth: json['date_of_birth'] == null
            ? null
            : DateTime.tryParse(json['date_of_birth'] as String),
        gender: _trimOrNull(json['gender']),
        phone: _trimOrNull(json['phone']),
        emergencyContactName: _trimOrNull(json['emergency_contact_name']),
        emergencyContactPhone: _trimOrNull(json['emergency_contact_phone']),
        heightCm: (json['height_cm'] as num?)?.toDouble(),
        weightKg: (json['weight_kg'] as num?)?.toDouble(),
        targetWeightKg: (json['target_weight_kg'] as num?)?.toDouble(),
        activityLevel: _trimOrNull(json['activity_level']),
        bloodGroup: _trimOrNull(json['blood_group']),
        avatarUrl: _trimOrNull(json['avatar_url']),
        createdAt: json['created_at'] == null
            ? null
            : DateTime.tryParse(json['created_at'] as String),
        updatedAt: json['updated_at'] == null
            ? null
            : DateTime.tryParse(json['updated_at'] as String),
      );

  /// Wraps [profile] as a model.
  factory UserProfileModel.fromEntity(UserProfile profile) => UserProfileModel(
        id: profile.id,
        email: profile.email,
        fullName: profile.fullName,
        role: profile.role,
        dateOfBirth: profile.dateOfBirth,
        gender: profile.gender,
        phone: profile.phone,
        emergencyContactName: profile.emergencyContactName,
        emergencyContactPhone: profile.emergencyContactPhone,
        heightCm: profile.heightCm,
        weightKg: profile.weightKg,
        targetWeightKg: profile.targetWeightKg,
        activityLevel: profile.activityLevel,
        bloodGroup: profile.bloodGroup,
        avatarUrl: profile.avatarUrl,
        createdAt: profile.createdAt,
        updatedAt: profile.updatedAt,
      );

  /// Auth/user id.
  final String id;

  /// Account email.
  final String email;

  /// Display name.
  final String? fullName;

  /// Platform role wire name.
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

  /// Activity level.
  final String? activityLevel;

  /// Blood group.
  final String? bloodGroup;

  /// Optional avatar URL.
  final String? avatarUrl;

  /// Creation timestamp.
  final DateTime? createdAt;

  /// Last update timestamp.
  final DateTime? updatedAt;

  static String? _trimOrNull(Object? value) {
    if (value is! String) {
      return null;
    }
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  /// Serializes the `users` columns.
  Map<String, dynamic> toUserJson() => <String, dynamic>{
        'full_name': _trimOrNull(fullName),
      };

  /// Serializes the `patients` columns.
  Map<String, dynamic> toPatientJson() => <String, dynamic>{
        'date_of_birth': dateOfBirth?.toIso8601String().split('T').first,
        'gender': _trimOrNull(gender),
        'phone': _trimOrNull(phone),
        'emergency_contact_name': _trimOrNull(emergencyContactName),
        'emergency_contact_phone': _trimOrNull(emergencyContactPhone),
        'height_cm': heightCm,
        'weight_kg': weightKg,
        'target_weight_kg': targetWeightKg,
        'activity_level': _trimOrNull(activityLevel),
        'blood_group': _trimOrNull(bloodGroup),
        'avatar_url': _trimOrNull(avatarUrl),
      };

  @override
  Map<String, dynamic> toJson() => <String, dynamic>{
        ...toUserJson(),
        ...toPatientJson(),
        'id': id,
        'email': email,
        'role': role,
        'created_at': createdAt?.toIso8601String(),
        'updated_at': updatedAt?.toIso8601String(),
      };

  @override
  UserProfile toEntity() => UserProfile(
        id: id,
        email: email,
        fullName: fullName,
        role: role,
        dateOfBirth: dateOfBirth,
        gender: gender,
        phone: phone,
        emergencyContactName: emergencyContactName,
        emergencyContactPhone: emergencyContactPhone,
        heightCm: heightCm,
        weightKg: weightKg,
        targetWeightKg: targetWeightKg,
        activityLevel: activityLevel,
        bloodGroup: bloodGroup,
        avatarUrl: avatarUrl,
        createdAt: createdAt,
        updatedAt: updatedAt,
      );

  @override
  List<Object?> get props => toJson().values.toList();
}

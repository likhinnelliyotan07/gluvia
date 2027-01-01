import 'dart:typed_data';

import 'package:glnetwork/glnetwork.dart';
import 'package:supabase_integration/supabase_integration.dart';

import '../../domain/entities/allergy.dart';
import '../../domain/entities/diet_preference.dart';
import '../../domain/entities/medical_condition.dart';
import '../../domain/entities/onboarding_options.dart';
import '../../domain/entities/patient_onboarding_data.dart';
import '../../domain/entities/patient_profile_details.dart';
import '../models/allergy_model.dart';
import '../models/diet_preference_model.dart';
import '../models/medical_condition_model.dart';
import '../models/onboarding_option_models.dart';
import '../models/patient_profile_model.dart';

/// Remote data source contract for the onboarding feature.
abstract class OnboardingRemoteDatasource {
  /// Fetches the option catalogs (allergens, conditions, diet types).
  Future<OnboardingOptions> fetchOptions();

  /// Persists the collected onboarding [data].
  Future<void> persist(PatientOnboardingData data);

  /// Uploads a profile photo and returns its public URL.
  Future<String> uploadAvatar({
    required Uint8List bytes,
    required String fileName,
  });

  /// Returns `true` when the current patient has completed onboarding.
  Future<bool> isOnboardingCompleted();
}

/// Supabase-backed implementation routed through
/// `package:supabase_integration`; never calls Supabase directly.
class OnboardingRemoteDatasourceImpl implements OnboardingRemoteDatasource {
  /// Creates the datasource.
  OnboardingRemoteDatasourceImpl({required SupabaseTableGateway gateway})
      : _gateway = gateway;

  final SupabaseTableGateway _gateway;

  @override
  Future<OnboardingOptions> fetchOptions() async {
    final allergens = await _fetchTable(
      'allergy_options',
      AllergenOptionModel.fromJson,
    );
    final conditions = await _fetchTable(
      'condition_options',
      ConditionOptionModel.fromJson,
    );
    final dietTypes = await _fetchTable(
      'diet_type_options',
      DietTypeOptionModel.fromJson,
    );
    return OnboardingOptions(
      allergens: allergens.map((model) => model.toEntity()).toList(),
      conditions: conditions.map((model) => model.toEntity()).toList(),
      dietTypes: dietTypes.map((model) => model.toEntity()).toList(),
    );
  }

  @override
  Future<bool> isOnboardingCompleted() async {
    final patientId = _gateway.currentUserId;
    if (patientId == null) return false;
    final rows = await _gateway.selectWhere(
      'patients',
      matchColumn: 'id',
      matchValue: patientId,
    );
    final row = rows.firstOrNull;
    if (row == null) return false;
    return row['onboarding_completed_at'] != null;
  }

  @override
  Future<String> uploadAvatar({
    required Uint8List bytes,
    required String fileName,
  }) async {
    final patientId = _gateway.currentUserId;
    if (patientId == null) {
      throw const NetworkException('Sign in before uploading a profile photo.');
    }
    final sanitized = fileName.replaceAll(RegExp(r'[^a-zA-Z0-9._-]'), '_');
    return _gateway.uploadPublicBytes(
      bucket: 'avatars',
      path: '$patientId/$sanitized',
      bytes: bytes,
    );
  }

  @override
  Future<void> persist(PatientOnboardingData data) async {
    final patientId = _gateway.currentUserId;
    if (patientId == null) {
      throw const NetworkException('Sign in before submitting onboarding.');
    }
    await _persistProfile(patientId, data.profile);
    await _persistAllergies(patientId, data.allergies);
    await _persistConditions(patientId, data.medicalConditions);
    await _persistDiet(patientId, data.dietPreference);
  }

  Future<void> _persistProfile(
    String patientId,
    PatientProfileDetails profile,
  ) =>
      _gateway.update(
        'patients',
        PatientProfileModel.fromEntity(profile).toJson()
          ..['onboarding_completed_at'] = DateTime.now().toIso8601String(),
        matchColumn: 'id',
        matchValue: patientId,
      );

  Future<void> _persistAllergies(String patientId, List<Allergy> allergies) =>
      _replaceRows(
        table: 'allergies',
        patientId: patientId,
        rows: allergies
            .map(
              (allergy) =>
                  AllergyModel.fromEntity(allergy).toRowJson(patientId),
            )
            .toList(),
      );

  Future<void> _persistConditions(
    String patientId,
    List<MedicalCondition> conditions,
  ) =>
      _replaceRows(
        table: 'medical_conditions',
        patientId: patientId,
        rows: conditions
            .map(
              (condition) => MedicalConditionModel.fromEntity(condition)
                  .toRowJson(patientId),
            )
            .toList(),
      );

  Future<void> _persistDiet(
    String patientId,
    DietPreference? dietPreference,
  ) =>
      _replaceRows(
        table: 'diet_preferences',
        patientId: patientId,
        rows: dietPreference == null
            ? const <Map<String, dynamic>>[]
            : <Map<String, dynamic>>[
                DietPreferenceModel.fromEntity(dietPreference)
                    .toRowJson(patientId),
              ],
      );

  /// Idempotent write: clears the patient's rows then inserts fresh ones.
  Future<void> _replaceRows({
    required String table,
    required String patientId,
    required List<Map<String, dynamic>> rows,
  }) async {
    await _gateway.deleteWhere(
      table,
      matchColumn: 'patient_id',
      matchValue: patientId,
    );
    if (rows.isNotEmpty) {
      await _gateway.insert(table, rows);
    }
  }

  /// Fetches active catalog rows sorted by display order.
  Future<List<T>> _fetchTable<T>(
    String table,
    T Function(Map<String, dynamic>) fromJson,
  ) async {
    final rows = await _gateway.selectWhere(
      table,
      matchColumn: 'is_active',
      matchValue: true,
    );
    rows.sort(
      (a, b) => ((a['display_order'] as num?) ?? 0)
          .compareTo((b['display_order'] as num?) ?? 0),
    );
    return rows.map(fromJson).toList();
  }
}

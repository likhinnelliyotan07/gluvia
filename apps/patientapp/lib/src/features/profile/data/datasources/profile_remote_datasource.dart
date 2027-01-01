import 'package:glnetwork/glnetwork.dart';
import 'package:supabase_integration/supabase_integration.dart';

import '../models/user_profile_model.dart';

/// Remote data source contract for the profile feature.
abstract class ProfileRemoteDatasource {
  /// Fetches the merged profile of the signed-in user.
  Future<UserProfileModel> fetchProfile();

  /// Persists profile [changes] for the signed-in user.
  Future<void> persistProfile(Map<String, dynamic> changes);
}

/// Supabase-backed implementation routed through
/// `package:supabase_integration`; never calls Supabase directly.
class ProfileRemoteDatasourceImpl implements ProfileRemoteDatasource {
  /// Creates the datasource.
  ProfileRemoteDatasourceImpl({required SupabaseTableGateway gateway})
      : _gateway = gateway;

  final SupabaseTableGateway _gateway;

  @override
  Future<UserProfileModel> fetchProfile() async {
    final userId = _requireUserId();
    final userRows = await _gateway.selectWhere(
      'users',
      matchColumn: 'id',
      matchValue: userId,
    );
    final patientRows = await _gateway.selectWhere(
      'patients',
      matchColumn: 'id',
      matchValue: userId,
    );
    final userRow = userRows.firstOrNull ?? const <String, dynamic>{};
    final patientRow = patientRows.firstOrNull ?? const <String, dynamic>{};
    return UserProfileModel.fromJson({
      ...userRow,
      ...patientRow,
      'id': userId,
    });
  }

  @override
  Future<void> persistProfile(Map<String, dynamic> changes) async {
    final userId = _requireUserId();
    final userKeys = {'full_name'};
    final userChanges = <String, dynamic>{
      for (final entry in changes.entries)
        if (userKeys.contains(entry.key)) entry.key: entry.value,
    };
    final patientChanges = <String, dynamic>{
      for (final entry in changes.entries)
        if (!userKeys.contains(entry.key)) entry.key: entry.value,
    };
    if (userChanges.isNotEmpty) {
      await _gateway.update(
        'users',
        userChanges,
        matchColumn: 'id',
        matchValue: userId,
      );
    }
    if (patientChanges.isNotEmpty) {
      await _gateway.update(
        'patients',
        patientChanges,
        matchColumn: 'id',
        matchValue: userId,
      );
    }
  }

  String _requireUserId() {
    final userId = _gateway.currentUserId;
    if (userId == null) {
      throw const NetworkException('Sign in to load your profile.');
    }
    return userId;
  }
}

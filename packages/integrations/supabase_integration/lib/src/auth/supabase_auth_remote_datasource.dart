import 'package:glauth/glauth.dart';
import 'package:glconstants/glconstants.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../clients/supabase_client_provider.dart';

/// Supabase-backed implementation of the glauth remote auth data source.
///
/// This is the only place in the app stack that calls Supabase auth;
/// every sign-in/sign-up request flows through the glauth repository.
class SupabaseAuthRemoteDatasource implements AuthRemoteDatasource {
  /// Creates the datasource.
  ///
  /// [defaultRole] is stored in the user metadata on sign-up so backend
  /// triggers/RLS can assign platform-specific roles per application.
  SupabaseAuthRemoteDatasource({
    required SupabaseClientProvider clientProvider,
    UserRole defaultRole = UserRole.patient,
  })  : _clientProvider = clientProvider,
        _defaultRole = defaultRole;

  final SupabaseClientProvider _clientProvider;
  final UserRole _defaultRole;

  @override
  Future<SessionModel> signIn({
    required String email,
    required String password,
  }) =>
      _guard(() async {
        final response = await _authClient.signInWithPassword(
          email: email,
          password: password,
        );
        final session = response.session;
        final user = response.user;
        if (session == null || user == null) {
          throw const GlAuthException('Supabase returned no session.');
        }
        return _toSessionModel(user, session);
      });

  @override
  Future<SessionModel?> signUp({
    required String email,
    required String password,
    String? displayName,
    UserRole? role,
  }) =>
      _guard(() async {
        final effectiveRole = role ?? _defaultRole;
        final response = await _authClient.signUp(
          email: email,
          password: password,
          data: <String, dynamic>{
            'role': effectiveRole.wireName,
            if (displayName != null && displayName.trim().isNotEmpty)
              'display_name': displayName.trim(),
          },
        );
        final session = response.session;
        final user = response.user;
        if (session == null || user == null) {
          // Email confirmation is required before a session exists.
          return null;
        }
        return _toSessionModel(user, session);
      });

  @override
  Future<SessionModel?> signInWithGoogle() =>
      _signInWithOAuth(OAuthProvider.google);

  @override
  Future<SessionModel?> signInWithApple() =>
      _signInWithOAuth(OAuthProvider.apple);

  @override
  Future<void> resetPassword({required String email}) => _guard(
        () => _authClient.resetPasswordForEmail(email.trim()),
      );

  @override
  Future<void> resendConfirmationEmail({required String email}) => _guard(
        () => _authClient.resend(
          type: OtpType.signup,
          email: email.trim(),
        ),
      );

  Future<SessionModel?> _signInWithOAuth(OAuthProvider provider) =>
      _guard(() async {
        await _authClient.signInWithOAuth(provider);
        final session = _authClient.currentSession;
        final user = _authClient.currentUser;
        if (session == null || user == null) return null;
        return _toSessionModel(user, session);
      });

  @override
  Future<SessionModel?> restoreSession() => _guard(() async {
        final session = _authClient.currentSession;
        final user = _authClient.currentUser;
        if (session == null || user == null) {
          return null;
        }
        return _toSessionModel(user, session);
      });

  @override
  Future<void> signOut() => _guard(() => _authClient.signOut());

  GoTrueClient get _authClient {
    if (!_clientProvider.isInitialized) {
      throw const GlAuthException(
        'Supabase is not configured; authentication is unavailable.',
      );
    }
    return Supabase.instance.client.auth;
  }

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on AuthException catch (error) {
      throw GlAuthException(error.message);
    }
  }

  SessionModel _toSessionModel(User user, Session session) {
    final metadata = user.userMetadata;
    final createdAt = DateTime.parse(user.createdAt);
    final updatedAt =
        user.updatedAt == null ? createdAt : DateTime.parse(user.updatedAt!);
    return SessionModel(
      user: AuthUserModel(
        id: user.id,
        createdAt: createdAt,
        updatedAt: updatedAt,
        email: user.email ?? '',
        role: UserRole.fromWireName(metadata?['role'] as String? ?? ''),
        displayName: metadata?['display_name'] as String?,
      ),
      expiresAt: DateTime.fromMillisecondsSinceEpoch(
        (session.expiresAt ?? 0) * 1000,
      ),
    );
  }
}

import 'dart:async';

import 'package:glconstants/glconstants.dart';

import '../../domain/entities/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../datasources/auth_remote_datasource.dart';

/// Implementation of [AuthRepository] coordinating remote and local
/// data sources.
class AuthRepositoryImpl implements AuthRepository {
  /// Creates the repository.
  AuthRepositoryImpl({
    required AuthRemoteDatasource remote,
    required AuthLocalDatasource local,
  })  : _remote = remote,
        _local = local;

  final AuthRemoteDatasource _remote;
  final AuthLocalDatasource _local;
  final StreamController<AuthUser?> _authStateController =
      StreamController<AuthUser?>.broadcast();

  @override
  Future<AuthUser?> signIn({
    required String email,
    required String password,
  }) async {
    final session = await _remote.signIn(email: email, password: password);
    await _local.saveSession(session);
    final user = session.user.toEntity();
    _authStateController.add(user);
    return user;
  }

  @override
  Future<AuthUser?> signUp({
    required String email,
    required String password,
    String? displayName,
    UserRole? role,
  }) async {
    final session = await _remote.signUp(
      email: email,
      password: password,
      displayName: displayName,
      role: role,
    );
    if (session == null) {
      // The backend requires email confirmation before a session exists.
      return null;
    }
    await _local.saveSession(session);
    final user = session.user.toEntity();
    _authStateController.add(user);
    return user;
  }

  @override
  Future<AuthUser?> signInWithGoogle() async {
    final session = await _remote.signInWithGoogle();
    if (session == null) return null;
    await _local.saveSession(session);
    final user = session.user.toEntity();
    _authStateController.add(user);
    return user;
  }

  @override
  Future<AuthUser?> signInWithApple() async {
    final session = await _remote.signInWithApple();
    if (session == null) return null;
    await _local.saveSession(session);
    final user = session.user.toEntity();
    _authStateController.add(user);
    return user;
  }

  @override
  Future<void> resetPassword({required String email}) =>
      _remote.resetPassword(email: email);

  @override
  Future<void> resendConfirmationEmail({required String email}) =>
      _remote.resendConfirmationEmail(email: email);

  @override
  Future<void> signOut() async {
    await _remote.signOut();
    await _local.clearSession();
    _authStateController.add(null);
  }

  @override
  Future<AuthUser?> restoreSession() async {
    final remoteSession = await _remote.restoreSession();
    final session = remoteSession ?? await _local.restoreSession();
    if (session == null) return null;
    final entity = session.toEntity();
    if (entity.isExpired) {
      await _local.clearSession();
      return null;
    }
    _authStateController.add(entity.user);
    return entity.user;
  }

  @override
  Stream<AuthUser?> watchAuthState() => _authStateController.stream;

  /// Releases internal resources.
  void dispose() {
    _authStateController.close();
  }
}

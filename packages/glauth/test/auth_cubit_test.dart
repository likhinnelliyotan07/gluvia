import 'package:flutter_test/flutter_test.dart';
import 'package:glauth/src/domain/entities/auth_user.dart';
import 'package:glauth/src/domain/repositories/auth_repository.dart';
import 'package:glauth/src/presentation/auth_cubit.dart';
import 'package:glauth/src/presentation/auth_state.dart';
import 'package:glconstants/glconstants.dart';

class _FakeAuthRepository implements AuthRepository {
  @override
  Future<AuthUser?> signIn({
    required String email,
    required String password,
  }) async {
    throw UnsupportedError('TODO: implement in real datasource');
  }

  @override
  Future<AuthUser?> signUp({
    required String email,
    required String password,
    String? displayName,
    UserRole? role,
  }) async {
    throw UnsupportedError('TODO: implement in real datasource');
  }

  @override
  Future<AuthUser?> signInWithGoogle() async => null;

  @override
  Future<AuthUser?> signInWithApple() async => null;

  @override
  Future<void> resetPassword({required String email}) async {}

  @override
  Future<void> resendConfirmationEmail({required String email}) async {}

  @override
  Future<void> signOut() async {}

  @override
  Future<AuthUser?> restoreSession() async => null;

  @override
  Stream<AuthUser?> watchAuthState() => const Stream.empty();
}

void main() {
  group('AuthCubit', () {
    test('starts in the unknown state', () {
      final cubit = AuthCubit(repository: _FakeAuthRepository());
      expect(cubit.state.status, AuthStatus.unknown);
      cubit.close();
    });

    test('restoreSession maps no session to unauthenticated', () async {
      final cubit = AuthCubit(repository: _FakeAuthRepository());
      await cubit.restoreSession();
      expect(cubit.state.status, AuthStatus.unauthenticated);
      expect(cubit.state.user, isNull);
      cubit.close();
    });

    test('signIn failure maps to unauthenticated with message', () async {
      final cubit = AuthCubit(repository: _FakeAuthRepository());
      await cubit.signIn(email: 'dev@gluvia.invalid', password: 'secret');
      expect(cubit.state.status, AuthStatus.unauthenticated);
      expect(cubit.state.errorMessage, isNotNull);
      cubit.close();
    });

    test('signUp failure maps to unauthenticated with message', () async {
      final cubit = AuthCubit(repository: _FakeAuthRepository());
      await cubit.signUp(
        email: 'dev@gluvia.invalid',
        password: 'secret',
        displayName: 'Dev',
      );
      expect(cubit.state.status, AuthStatus.unauthenticated);
      expect(cubit.state.errorMessage, isNotNull);
      expect(cubit.state.isSignUpConfirmationPending, isFalse);
      cubit.close();
    });
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glauth/glauth.dart';
import 'package:glconstants/glconstants.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/app.dart';
import '../../../../core/di/injection_container.dart';

/// Sign-in page for Gluvia Clinical (`CarePro`).
class LoginPage extends StatelessWidget {
  /// Creates the page.
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final authCubit = getIt<AuthCubit>();
    final l10n = GlJsonLocalizations.of(context);

    return BlocConsumer<AuthCubit, AuthState>(
      bloc: authCubit,
      listenWhen: (prev, curr) =>
          curr.pendingEmail != null &&
          curr.errorMessage != prev.errorMessage &&
          (curr.errorMessage?.toLowerCase().contains('not confirmed') ?? false),
      listener: (context, state) {
        final email = Uri.encodeComponent(state.pendingEmail ?? '');
        context.go('${RouteConstants.confirmEmailPath}?email=$email');
      },
      builder: (context, state) {
        return GlLoginView(
          brandVariant: GlSplashBrandVariant.doctorStethoscope,
          illustrationAsset: AssetConstants.authIllustration,
          isLoading: state.isLoading,
          errorMessage: state.errorMessage,
          infoMessage: state.isPasswordResetSent ? l10n.authResetSent : null,
          onLocaleSelected: GluviaClinicalApp.localeController.setLocale,
          onSignIn: (email, password, _) =>
              authCubit.signIn(email: email, password: password),
          onGoogleSignIn: authCubit.signInWithGoogle,
          onAppleSignIn: authCubit.signInWithApple,
          onForgotPassword: (email) {
            if (email.isNotEmpty) authCubit.resetPassword(email: email);
          },
          onSecondaryAction: () => context.go(RouteConstants.signupPath),
        );
      },
    );
  }
}

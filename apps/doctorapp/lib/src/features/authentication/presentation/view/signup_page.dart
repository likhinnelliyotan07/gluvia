import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glauth/glauth.dart';
import 'package:glconstants/glconstants.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/app.dart';
import '../../../../core/di/injection_container.dart';

/// Sign-up page for Gluvia Clinical (`CarePro`).
class SignupPage extends StatelessWidget {
  /// Creates the page.
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    final authCubit = getIt<AuthCubit>();
    final l10n = GlJsonLocalizations.of(context);

    return BlocBuilder<AuthCubit, AuthState>(
      bloc: authCubit,
      builder: (context, state) {
        return GlSignupView<UserRole>(
          brandVariant: GlSplashBrandVariant.doctorStethoscope,
          illustrationAsset: AssetConstants.authIllustration,
          isLoading: state.isLoading,
          errorMessage: state.errorMessage,
          infoMessage: state.isSignUpConfirmationPending
              ? l10n.authConfirmPending
              : null,
          onLocaleSelected: GluviaClinicalApp.localeController.setLocale,
          onSignUp: (name, email, password, _) => authCubit.signUp(
            email: email,
            password: password,
            displayName: name,
            role: UserRole.doctor,
          ),
          onSignInLink: () => context.go(RouteConstants.loginPath),
        );
      },
    );
  }
}

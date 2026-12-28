import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glauth/glauth.dart';
import 'package:glconstants/glconstants.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/app.dart';
import '../../../../core/di/injection_container.dart';

/// Sign-up page for Gluvia Care (`TeamWell`), with role selection for
/// Health Coach, Fitness Coach, Diet Coach, and Admin.
class SignupPage extends StatelessWidget {
  /// Creates the page.
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    final authCubit = getIt<AuthCubit>();
    final l10n = GlJsonLocalizations.of(context);
    final roleOptions = [
      GlRoleOption(
        value: UserRole.healthCoach,
        label: l10n.authRoleHealthCoach,
        icon: Icons.favorite_outline,
      ),
      GlRoleOption(
        value: UserRole.fitnessCoach,
        label: l10n.authRoleFitnessCoach,
        icon: Icons.fitness_center_outlined,
      ),
      GlRoleOption(
        value: UserRole.dietCoach,
        label: l10n.authRoleDietCoach,
        icon: Icons.restaurant_outlined,
      ),
      GlRoleOption(
        value: UserRole.superAdmin,
        label: l10n.authRoleAdmin,
        icon: Icons.admin_panel_settings_outlined,
      ),
    ];

    return BlocConsumer<AuthCubit, AuthState>(
      bloc: authCubit,
      listenWhen: (prev, curr) =>
          !prev.isSignUpConfirmationPending && curr.isSignUpConfirmationPending,
      listener: (context, state) {
        final email = Uri.encodeComponent(state.pendingEmail ?? '');
        context.go('${RouteConstants.confirmEmailPath}?email=$email');
      },
      builder: (context, state) {
        return GlSignupView<UserRole>(
          brandVariant: GlSplashBrandVariant.coachTeam,
          illustrationAsset: AssetConstants.authIllustration,
          roleOptions: roleOptions,
          initialRole: UserRole.healthCoach,
          isLoading: state.isLoading,
          errorMessage: state.errorMessage,
          infoMessage: state.isSignUpConfirmationPending
              ? l10n.authConfirmPending
              : null,
          onLocaleSelected: GluviaCareApp.localeController.setLocale,
          onSignUp: (name, email, password, role) => authCubit.signUp(
            email: email,
            password: password,
            displayName: name,
            role: role ?? UserRole.healthCoach,
          ),
          onSignInLink: () => context.go(RouteConstants.loginPath),
        );
      },
    );
  }
}

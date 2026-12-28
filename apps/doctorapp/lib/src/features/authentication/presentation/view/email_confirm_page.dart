import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glauth/glauth.dart';
import 'package:glconstants/glconstants.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/injection_container.dart';

/// Email confirmation page for Gluvia Clinical (`CarePro`).
class EmailConfirmPage extends StatelessWidget {
  /// Creates the page.
  const EmailConfirmPage({super.key, required this.email});

  /// Email address awaiting verification.
  final String email;

  @override
  Widget build(BuildContext context) {
    final authCubit = getIt<AuthCubit>();
    final l10n = GlJsonLocalizations.of(context);

    return BlocBuilder<AuthCubit, AuthState>(
      bloc: authCubit,
      builder: (context, state) {
        final targetEmail =
            email.isNotEmpty ? email : (state.pendingEmail ?? '');
        return GlEmailConfirmView(
          brandVariant: GlSplashBrandVariant.doctorStethoscope,
          email: targetEmail,
          isLoading: state.isLoading,
          errorMessage: state.errorMessage,
          infoMessage: state.isConfirmationResent
              ? l10n.translate('authConfirmResent')
              : null,
          onResendEmail: () =>
              authCubit.resendConfirmationEmail(email: targetEmail),
          onBackToSignIn: () => context.go(RouteConstants.loginPath),
        );
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glauth/glauth.dart';
import 'package:glconstants/glconstants.dart';
import 'package:go_router/go_router.dart';
import 'package:glui/glui.dart';

import '../../../../core/di/injection_container.dart';
import '../../../../core/extensions/context_extensions.dart';

/// Email/password sign-in form backed by [AuthCubit].
class LoginForm extends StatefulWidget {
  /// Creates the form.
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return BlocProvider(
      create: (_) => getIt<AuthCubit>(),
      child: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state.status == AuthStatus.authenticated) {
            context.go(RouteConstants.onboardingPath);
          }
        },
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(GlSpacing.xl),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.loginTitle,
                  style: textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: GlSpacing.lg),
                Text(
                  l10n.loginSubtitle,
                  style: textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: GlSpacing.xl),
                GlTextField(
                  controller: _emailController,
                  label: l10n.loginEmailLabel,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: GlSpacing.md),
                GlPasswordField(
                  controller: _passwordController,
                  label: l10n.loginPasswordLabel,
                ),
                const SizedBox(height: GlSpacing.lg),
                GlButton(
                  label: l10n.loginSubmitButton,
                  onPressed: () => context.read<AuthCubit>().signIn(
                        email: _emailController.text,
                        password: _passwordController.text,
                      ),
                ),
                if (state.status == AuthStatus.unauthenticated &&
                    state.errorMessage != null) ...[
                  const SizedBox(height: GlSpacing.md),
                  Text(
                    state.errorMessage!,
                    style: textTheme.bodySmall?.copyWith(color: scheme.error),
                    textAlign: TextAlign.center,
                  ),
                ],
                const SizedBox(height: GlSpacing.lg),
                TextButton(
                  onPressed: () => context.go(RouteConstants.signupPath),
                  child: Text(l10n.loginCreateAccount),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

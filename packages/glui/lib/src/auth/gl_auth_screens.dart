import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

import '../splash/gl_splash_painters.dart';
import 'gl_auth_buttons.dart';
import 'gl_auth_header.dart';
import 'gl_auth_inputs.dart';
import 'gl_auth_shell.dart';
import 'gl_coach_role_selector.dart';

/// Pure presentation widget for the Login screen across all three apps.
class GlLoginView extends StatefulWidget {
  /// Creates a [GlLoginView].
  const GlLoginView({
    super.key,
    required this.brandVariant,
    required this.illustrationAsset,
    required this.onSignIn,
    required this.onGoogleSignIn,
    required this.onAppleSignIn,
    required this.onForgotPassword,
    required this.onSecondaryAction,
    this.onLocaleSelected,
    this.isLoading = false,
    this.errorMessage,
    this.infoMessage,
  });

  final GlSplashBrandVariant brandVariant;
  final String illustrationAsset;
  final void Function(String email, String password, bool rememberMe) onSignIn;
  final VoidCallback onGoogleSignIn;
  final VoidCallback onAppleSignIn;
  final void Function(String email) onForgotPassword;
  final VoidCallback onSecondaryAction;
  final ValueChanged<Locale>? onLocaleSelected;
  final bool isLoading;
  final String? errorMessage;
  final String? infoMessage;

  @override
  State<GlLoginView> createState() => _GlLoginViewState();
}

class _GlLoginViewState extends State<GlLoginView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _rememberMe = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      widget.onSignIn(
        _emailController.text.trim(),
        _passwordController.text,
        _rememberMe,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final dims = GlDimensions.of(context);
    final l10n = GlJsonLocalizations.of(context);
    final splashTheme = GlSplashThemeExtension.of(context);

    return GlAuthShell(
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            GlAuthHeader(
              brandVariant: widget.brandVariant,
              illustrationAsset: widget.illustrationAsset,
              onLocaleSelected: widget.onLocaleSelected,
            ),
            SizedBox(height: dims.spacingSm),
            Text(
              l10n.authWelcomeTitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: dims.authHeadingFontSize,
                fontWeight: FontWeight.w800,
                color: splashTheme.taglineColor,
              ),
            ),
            SizedBox(height: dims.spacingXs),
            Text(
              l10n.authWelcomeSubtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: dims.authSubheadingFontSize,
                color: splashTheme.descriptionColor,
              ),
            ),
            SizedBox(height: dims.spacingMd),
            _StatusBanner(
              errorMessage: widget.errorMessage,
              infoMessage: widget.infoMessage,
            ),
            GlAuthTextField(
              controller: _emailController,
              hintText: l10n.authEmailHint,
              prefixIcon: Icons.mail_outline,
              keyboardType: TextInputType.emailAddress,
              validator: (v) =>
                  (v == null || !v.contains('@')) ? l10n.authEmailHint : null,
            ),
            SizedBox(height: dims.spacingSm + 4),
            GlAuthTextField(
              controller: _passwordController,
              hintText: l10n.authPasswordHint,
              prefixIcon: Icons.lock_outline,
              isPassword: true,
              textInputAction: TextInputAction.done,
              validator: (v) =>
                  (v == null || v.length < 6) ? l10n.authPasswordHint : null,
            ),
            SizedBox(height: dims.spacingSm + 2),
            GlAuthRememberRow(
              rememberMe: _rememberMe,
              onRememberChanged: (value) => setState(() => _rememberMe = value),
              onForgotPassword: () =>
                  widget.onForgotPassword(_emailController.text.trim()),
            ),
            SizedBox(height: dims.spacingMd),
            GlAuthPrimaryButton(
              label: l10n.authSignInButton,
              isLoading: widget.isLoading,
              onPressed: _submit,
            ),
            GlAuthSocialButtons(
              onGooglePressed: widget.isLoading ? null : widget.onGoogleSignIn,
              onApplePressed: widget.isLoading ? null : widget.onAppleSignIn,
            ),
            SizedBox(height: dims.spacingMd),
            GlAuthFooterLink(
              prompt: l10n.authNoAccountPrompt,
              actionLabel: l10n.authNoAccountAction,
              onAction: widget.onSecondaryAction,
            ),
          ],
        ),
      ),
    );
  }
}

/// Pure presentation widget for the Sign Up screen across all three apps.
class GlSignupView<R> extends StatefulWidget {
  /// Creates a [GlSignupView].
  const GlSignupView({
    super.key,
    required this.brandVariant,
    required this.illustrationAsset,
    required this.onSignUp,
    required this.onSignInLink,
    this.roleOptions,
    this.initialRole,
    this.onLocaleSelected,
    this.isLoading = false,
    this.errorMessage,
    this.infoMessage,
  });

  final GlSplashBrandVariant brandVariant;
  final String illustrationAsset;
  final void Function(String fullName, String email, String password, R? role)
      onSignUp;
  final VoidCallback onSignInLink;
  final List<GlRoleOption<R>>? roleOptions;
  final R? initialRole;
  final ValueChanged<Locale>? onLocaleSelected;
  final bool isLoading;
  final String? errorMessage;
  final String? infoMessage;

  @override
  State<GlSignupView<R>> createState() => _GlSignupViewState<R>();
}

class _GlSignupViewState<R> extends State<GlSignupView<R>> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  late R? _selectedRole = widget.initialRole ??
      (widget.roleOptions != null && widget.roleOptions!.isNotEmpty
          ? widget.roleOptions!.first.value
          : null);

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      widget.onSignUp(
        _nameController.text.trim(),
        _emailController.text.trim(),
        _passwordController.text,
        _selectedRole,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final dims = GlDimensions.of(context);
    final l10n = GlJsonLocalizations.of(context);
    final splashTheme = GlSplashThemeExtension.of(context);
    final options = widget.roleOptions;

    return GlAuthShell(
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            GlAuthHeader(
              brandVariant: widget.brandVariant,
              illustrationAsset: widget.illustrationAsset,
              onLocaleSelected: widget.onLocaleSelected,
            ),
            SizedBox(height: dims.spacingSm),
            Text(
              l10n.authCreateTitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: dims.authHeadingFontSize,
                fontWeight: FontWeight.w800,
                color: splashTheme.taglineColor,
              ),
            ),
            SizedBox(height: dims.spacingXs),
            Text(
              l10n.authCreateSubtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: dims.authSubheadingFontSize,
                color: splashTheme.descriptionColor,
              ),
            ),
            SizedBox(height: dims.spacingMd),
            _StatusBanner(
              errorMessage: widget.errorMessage,
              infoMessage: widget.infoMessage,
            ),
            GlAuthTextField(
              controller: _nameController,
              hintText: l10n.authFullNameHint,
              prefixIcon: Icons.person_outline,
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? l10n.authFullNameHint
                  : null,
            ),
            SizedBox(height: dims.spacingSm + 4),
            GlAuthTextField(
              controller: _emailController,
              hintText: l10n.authEmailHint,
              prefixIcon: Icons.mail_outline,
              keyboardType: TextInputType.emailAddress,
              validator: (v) =>
                  (v == null || !v.contains('@')) ? l10n.authEmailHint : null,
            ),
            SizedBox(height: dims.spacingSm + 4),
            GlAuthTextField(
              controller: _passwordController,
              hintText: l10n.authPasswordHint,
              prefixIcon: Icons.lock_outline,
              isPassword: true,
              textInputAction: TextInputAction.done,
              validator: (v) =>
                  (v == null || v.length < 6) ? l10n.authPasswordHint : null,
            ),
            if (options != null &&
                options.isNotEmpty &&
                _selectedRole != null) ...[
              SizedBox(height: dims.spacingSm + 4),
              GlRoleSelector<R>(
                options: options,
                selected: _selectedRole as R,
                onChanged: (role) => setState(() => _selectedRole = role),
              ),
            ],
            SizedBox(height: dims.spacingMd),
            GlAuthPrimaryButton(
              label: l10n.authCreateButton,
              isLoading: widget.isLoading,
              onPressed: _submit,
            ),
            SizedBox(height: dims.spacingMd),
            GlAuthFooterLink(
              prompt: l10n.authHaveAccountPrompt,
              actionLabel: l10n.authSignInLink,
              onAction: widget.onSignInLink,
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusBanner extends StatelessWidget {
  const _StatusBanner({this.errorMessage, this.infoMessage});

  final String? errorMessage;
  final String? infoMessage;

  @override
  Widget build(BuildContext context) {
    final dims = GlDimensions.of(context);
    final scheme = Theme.of(context).colorScheme;
    final text = errorMessage ?? infoMessage;
    if (text == null || text.isEmpty) return const SizedBox.shrink();

    final isError = errorMessage != null;
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: dims.spacingSm + 4),
      padding: EdgeInsets.all(dims.spacingSm + 4),
      decoration: BoxDecoration(
        color:
            (isError ? scheme.error : scheme.primary).withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(dims.radiusMd),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 13,
          color: isError ? scheme.error : scheme.primary,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:glauth/glauth.dart';
import 'package:glconstants/glconstants.dart';

import 'onboarding_status_controller.dart';

/// Redirects between protected routes, onboarding (only when incomplete), and
/// the login page.
class AuthRouteGuard {
  /// Creates the guard.
  const AuthRouteGuard(this._authCubit, this._onboardingStatus);

  final AuthCubit _authCubit;
  final OnboardingStatusController _onboardingStatus;

  /// Returns the redirect target, or `null` to continue.
  String? redirect(BuildContext context, GoRouterState state) {
    final status = _authCubit.state.status;
    final isOnAuthPage = state.matchedLocation == RouteConstants.loginPath ||
        state.matchedLocation == RouteConstants.signupPath ||
        state.matchedLocation == RouteConstants.confirmEmailPath;
    final isOnPublicPage =
        isOnAuthPage || state.matchedLocation == RouteConstants.splashPath;

    if (status == AuthStatus.unauthenticated && !isOnPublicPage) {
      return RouteConstants.loginPath;
    }

    if (status == AuthStatus.authenticated && isOnPublicPage) {
      final completed = _onboardingStatus.isCompleted;
      if (completed == null) {
        _onboardingStatus.refresh();
        return null;
      }
      return completed
          ? RouteConstants.homePath
          : RouteConstants.onboardingPath;
    }

    return null;
  }
}

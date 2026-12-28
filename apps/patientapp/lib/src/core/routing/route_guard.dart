import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:glauth/glauth.dart';
import 'package:glconstants/glconstants.dart';

/// Redirects between protected routes and the login page.
///
/// TODO(auth): listen to auth changes via the router refresh notifier and
/// restore the session during bootstrap once sign-in is implemented.
class AuthRouteGuard {
  /// Creates the guard.
  const AuthRouteGuard(this._authCubit);

  final AuthCubit _authCubit;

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
    if (status == AuthStatus.authenticated && isOnAuthPage) {
      return RouteConstants.onboardingPath;
    }
    if (status == AuthStatus.authenticated && isOnPublicPage) {
      return RouteConstants.homePath;
    }
    return null;
  }
}

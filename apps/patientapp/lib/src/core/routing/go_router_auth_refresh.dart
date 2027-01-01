import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:glauth/glauth.dart';

import 'onboarding_status_controller.dart';

/// Notifies GoRouter whenever the authentication or onboarding completion state
/// changes.
class GoRouterAuthRefresh extends ChangeNotifier {
  /// Creates the refresh notifier.
  GoRouterAuthRefresh(
    Stream<AuthState> authState,
    this._onboardingStatus,
  ) {
    _onboardingStatus.addListener(notifyListeners);
    _subscription = authState.listen((state) {
      if (state.status == AuthStatus.authenticated) {
        _onboardingStatus.refresh();
      } else if (state.status == AuthStatus.unauthenticated) {
        _onboardingStatus.reset();
      }
      notifyListeners();
    });
  }

  final OnboardingStatusController _onboardingStatus;
  late final StreamSubscription<AuthState> _subscription;

  @override
  void dispose() {
    _onboardingStatus.removeListener(notifyListeners);
    _subscription.cancel();
    super.dispose();
  }
}

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:glauth/glauth.dart';

/// Notifies GoRouter whenever the authentication state changes.
class GoRouterAuthRefresh extends ChangeNotifier {
  /// Creates the refresh notifier.
  GoRouterAuthRefresh(Stream<AuthState> authState) {
    _subscription = authState.listen((_) => notifyListeners());
  }

  late final StreamSubscription<AuthState> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

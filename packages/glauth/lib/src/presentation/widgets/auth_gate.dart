import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../auth_cubit.dart';
import '../auth_state.dart';

/// Switches between [authenticated] and [unauthenticated] builders based
/// on the auth state; [AuthStatus.unknown] renders [loadingBuilder].
class AuthGate extends StatelessWidget {
  /// Creates the gate.
  const AuthGate({
    super.key,
    required this.authenticated,
    required this.unauthenticated,
    this.loadingBuilder,
  });

  /// Builder for authenticated content.
  final WidgetBuilder authenticated;

  /// Builder for unauthenticated content.
  final WidgetBuilder unauthenticated;

  /// Builder shown while the status is unknown.
  final WidgetBuilder? loadingBuilder;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        return switch (state.status) {
          AuthStatus.authenticated => authenticated(context),
          AuthStatus.unauthenticated => unauthenticated(context),
          AuthStatus.unknown => (loadingBuilder ?? _defaultLoading)(context),
        };
      },
    );
  }

  Widget _defaultLoading(BuildContext context) => const SizedBox.shrink();
}

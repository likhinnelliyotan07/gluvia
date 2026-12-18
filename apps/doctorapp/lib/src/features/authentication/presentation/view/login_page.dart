import 'package:flutter/material.dart';

import '../widgets/login_form.dart';

/// Sign-in page for Gluvia Clinical, powered by the shared glauth
/// feature.
class LoginPage extends StatelessWidget {
  /// Creates the page.
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: const LoginForm(),
        ),
      ),
    );
  }
}

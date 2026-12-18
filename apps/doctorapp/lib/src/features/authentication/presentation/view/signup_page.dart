import 'package:flutter/material.dart';

import '../widgets/signup_form.dart';

/// Sign-up page for Gluvia Clinical, powered by the shared glauth
/// feature.
class SignupPage extends StatelessWidget {
  /// Creates the page.
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: const SignupForm(),
        ),
      ),
    );
  }
}

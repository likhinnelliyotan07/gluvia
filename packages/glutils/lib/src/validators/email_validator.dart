import 'package:glconstants/glconstants.dart';

/// Validates email addresses against [ValidationConstants.emailPattern].
abstract final class GlEmailValidator {
  /// Whether [value] is a plausible email address.
  static bool isValid(String value) =>
      RegExp(ValidationConstants.emailPattern).hasMatch(value.trim());
}

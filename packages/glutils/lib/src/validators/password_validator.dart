import 'package:glconstants/glconstants.dart';

/// Password strength buckets.
enum GlPasswordStrength { invalid, weak, medium, strong }

/// Validates passwords against [ValidationConstants].
abstract final class GlPasswordValidator {
  /// Whether [value] satisfies the length constraints.
  static bool isValid(String value) =>
      value.length >= ValidationConstants.passwordMinLength &&
      value.length <= ValidationConstants.passwordMaxLength;

  /// Estimates the strength of [value].
  ///
  /// NOTE: UI hints only; actual strength rules are enforced server-side.
  static GlPasswordStrength strengthOf(String value) {
    if (!isValid(value)) return GlPasswordStrength.invalid;
    var score = 0;
    if (value.contains(RegExp('[a-z]'))) score++;
    if (value.contains(RegExp('[A-Z]'))) score++;
    if (value.contains(RegExp('[0-9]'))) score++;
    if (value.contains(RegExp('[^a-zA-Z0-9]'))) score++;
    if (score <= 2) return GlPasswordStrength.weak;
    if (score == 3) return GlPasswordStrength.medium;
    return GlPasswordStrength.strong;
  }
}

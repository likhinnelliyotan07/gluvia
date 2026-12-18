import 'package:flutter/material.dart';

/// Elevation shadow tokens.
abstract final class GlShadows {
  /// Card shadow for light themes.
  static const List<BoxShadow> card = [
    BoxShadow(
      color: Color(0x14000000),
      blurRadius: 8,
      offset: Offset(0, 2),
    ),
  ];

  /// Subtle shadow for flat elements.
  static const List<BoxShadow> subtle = [
    BoxShadow(
      color: Color(0x0A000000),
      blurRadius: 4,
      offset: Offset(0, 1),
    ),
  ];

  /// Raised shadow for overlays.
  static const List<BoxShadow> raised = [
    BoxShadow(
      color: Color(0x1F000000),
      blurRadius: 16,
      offset: Offset(0, 6),
    ),
  ];

  /// Card shadow for dark themes (softer).
  static const List<BoxShadow> cardDark = [
    BoxShadow(
      color: Color(0x33000000),
      blurRadius: 10,
      offset: Offset(0, 2),
    ),
  ];

  /// No shadow.
  static const List<BoxShadow> none = <BoxShadow>[];
}

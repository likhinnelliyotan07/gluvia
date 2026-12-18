import 'package:flutter/material.dart';

/// Single source of truth for the Gluvia color palette.
///
/// The values below are documented sample tokens for the initial Gluvia
/// brand. Update them here and every application follows automatically;
/// application widgets must never hardcode colors.
abstract final class GlColors {
  // ── Brand ────────────────────────────────────────────────────────────
  /// Primary brand color (Gluvia teal).
  static const Color brand = Color(0xFF00796B);

  /// Content color rendered on top of [brand].
  static const Color onBrand = Color(0xFFFFFFFF);

  /// Tinted brand container color.
  static const Color brandContainer = Color(0xFFB2DFDB);

  /// Content color on top of [brandContainer].
  static const Color onBrandContainer = Color(0xFF00332C);

  /// Secondary accent color (cyan).
  static const Color accent = Color(0xFF00ACC1);

  /// Content color on top of [accent].
  static const Color onAccent = Color(0xFFFFFFFF);

  // ── Semantic ─────────────────────────────────────────────────────────
  /// Success indicator color.
  static const Color success = Color(0xFF2E7D32);

  /// Warning indicator color.
  static const Color warning = Color(0xFFF9A825);

  /// Error/danger indicator color.
  static const Color danger = Color(0xFFC62828);

  /// Informational accent color.
  static const Color info = Color(0xFF1565C0);

  // ── CGM (sample range colors used by charts and badges) ──────────────
  /// Glucose below range.
  static const Color glucoseLow = Color(0xFFD32F2F);

  /// Glucose within range.
  static const Color glucoseInRange = Color(0xFF2E7D32);

  /// Glucose above range.
  static const Color glucoseHigh = Color(0xFFF57C00);

  // ── Light neutrals ───────────────────────────────────────────────────
  /// Primary content color for light themes.
  static const Color ink = Color(0xFF1D1B20);

  /// Secondary content color for light themes.
  static const Color inkSoft = Color(0xFF49454F);

  /// Outline/border color for light themes.
  static const Color outline = Color(0xFF79747E);

  /// Elevated surface color for light themes.
  static const Color surface = Color(0xFFFFFFFF);

  /// Alternative surface color for light themes.
  static const Color surfaceAlt = Color(0xFFF3F6F5);

  // ── Dark neutrals ────────────────────────────────────────────────────
  /// Primary content color for dark themes.
  static const Color inkDark = Color(0xFFE4E2E6);

  /// Secondary content color for dark themes.
  static const Color inkSoftDark = Color(0xFFBCB9C2);

  /// Outline/border color for dark themes.
  static const Color outlineDark = Color(0xFF938F99);

  /// Elevated surface color for dark themes.
  static const Color surfaceDark = Color(0xFF141515);

  /// Alternative surface color for dark themes.
  static const Color surfaceAltDark = Color(0xFF1C1E1D);
}

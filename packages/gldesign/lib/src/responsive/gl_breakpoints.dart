/// Responsive buckets shared by all Gluvia apps.
enum GlResponsiveSize { mobile, tablet, desktop }

/// Responsive breakpoints (widths in logical pixels).
abstract final class GlBreakpoints {
  /// Maximum width (exclusive) still considered mobile.
  static const double mobileMax = 600;

  /// Maximum width (exclusive) still considered tablet.
  static const double tabletMax = 1024;

  /// Whether [width] is in the mobile bucket.
  static bool isMobile(double width) => width < mobileMax;

  /// Whether [width] is in the tablet bucket.
  static bool isTablet(double width) => width >= mobileMax && width < tabletMax;

  /// Whether [width] is in the desktop bucket.
  static bool isDesktop(double width) => width >= tabletMax;

  /// The responsive bucket for [width].
  static GlResponsiveSize sizeOf(double width) {
    if (isMobile(width)) return GlResponsiveSize.mobile;
    if (isTablet(width)) return GlResponsiveSize.tablet;
    return GlResponsiveSize.desktop;
  }
}

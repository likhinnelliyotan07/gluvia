import 'package:flutter_test/flutter_test.dart';
import 'package:gldesign/gldesign.dart';

void main() {
  group('GlBreakpoints', () {
    test('partitions width ranges', () {
      expect(GlBreakpoints.sizeOf(320), GlResponsiveSize.mobile);
      expect(GlBreakpoints.sizeOf(600), GlResponsiveSize.tablet);
      expect(GlBreakpoints.sizeOf(1024), GlResponsiveSize.desktop);
    });

    test('helpers agree with buckets', () {
      expect(GlBreakpoints.isMobile(599.9), isTrue);
      expect(GlBreakpoints.isTablet(599.9), isFalse);
      expect(GlBreakpoints.isDesktop(2048), isTrue);
    });
  });

  group('GlSpacing', () {
    test('tokens increase monotonically', () {
      const values = [
        GlSpacing.xs,
        GlSpacing.sm,
        GlSpacing.md,
        GlSpacing.lg,
        GlSpacing.xl,
        GlSpacing.xxl,
        GlSpacing.xxxl,
      ];
      for (var i = 1; i < values.length; i++) {
        expect(values[i - 1] < values[i], isTrue);
      }
    });
  });
}

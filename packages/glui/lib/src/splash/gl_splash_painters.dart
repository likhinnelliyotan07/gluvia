import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

/// Brand emblem variants for [GlSplashBrandMark].
enum GlSplashBrandVariant {
  /// Heart outline with stylized wellness person (MyHealth / Patient app).
  patientHeart,

  /// Stethoscope emblem (CarePro / Doctor app).
  doctorStethoscope,

  /// Three-person team emblem (TeamWell / Coach & Admin app).
  coachTeam,
}

/// Paints the soft organic background blobs and optional medical `+` symbols.
class GlSplashBackgroundPainter extends CustomPainter {
  /// Creates a background painter driven by [splashTheme].
  const GlSplashBackgroundPainter({required this.splashTheme});

  final GlSplashThemeExtension splashTheme;

  @override
  void paint(Canvas canvas, Size size) {
    final blob1Paint = Paint()
      ..color = splashTheme.blobColor1.withValues(alpha: 0.55)
      ..style = PaintingStyle.fill;

    final blob2Paint = Paint()
      ..color = splashTheme.blobColor2.withValues(alpha: 0.65)
      ..style = PaintingStyle.fill;

    // Top-left organic curve
    canvas.drawCircle(
      Offset(-size.width * 0.12, size.height * 0.06),
      size.width * 0.42,
      blob1Paint,
    );

    // Top-right soft circle
    canvas.drawCircle(
      Offset(size.width * 1.05, size.height * 0.12),
      size.width * 0.34,
      blob2Paint,
    );

    // Mid-right organic wave
    canvas.drawCircle(
      Offset(size.width * 0.92, size.height * 0.52),
      size.width * 0.46,
      blob2Paint,
    );

    // Bottom-left soft wave
    canvas.drawCircle(
      Offset(size.width * 0.05, size.height * 0.88),
      size.width * 0.48,
      blob1Paint,
    );

    if (splashTheme.showMedicalPlus) {
      final plusPaint = Paint()
        ..color = splashTheme.plusSymbolColor.withValues(alpha: 0.7)
        ..style = PaintingStyle.fill;

      _drawPlus(
        canvas,
        Offset(size.width * 0.84, size.height * 0.10),
        size.width * 0.09,
        plusPaint,
      );
      _drawPlus(
        canvas,
        Offset(size.width * 0.12, size.height * 0.40),
        size.width * 0.08,
        plusPaint,
      );
      _drawPlus(
        canvas,
        Offset(size.width * 0.85, size.height * 0.88),
        size.width * 0.075,
        plusPaint,
      );
    }
  }

  void _drawPlus(Canvas canvas, Offset center, double extent, Paint paint) {
    final thickness = extent * 0.34;
    final radius = Radius.circular(thickness * 0.25);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: center, width: extent, height: thickness),
        radius,
      ),
      paint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: center, width: thickness, height: extent),
        radius,
      ),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant GlSplashBackgroundPainter oldDelegate) =>
      oldDelegate.splashTheme != splashTheme;
}

/// Paints the top brand emblem matching each app's splash screen.
class GlSplashBrandMark extends StatelessWidget {
  /// Creates a [GlSplashBrandMark].
  const GlSplashBrandMark({
    super.key,
    required this.variant,
    required this.size,
    required this.primaryColor,
    required this.secondaryColor,
  });

  final GlSplashBrandVariant variant;
  final double size;
  final Color primaryColor;
  final Color secondaryColor;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _BrandMarkPainter(
        variant: variant,
        primaryColor: primaryColor,
        secondaryColor: secondaryColor,
      ),
    );
  }
}

class _BrandMarkPainter extends CustomPainter {
  const _BrandMarkPainter({
    required this.variant,
    required this.primaryColor,
    required this.secondaryColor,
  });

  final GlSplashBrandVariant variant;
  final Color primaryColor;
  final Color secondaryColor;

  @override
  void paint(Canvas canvas, Size size) {
    switch (variant) {
      case GlSplashBrandVariant.patientHeart:
        _paintPatientHeart(canvas, size);
      case GlSplashBrandVariant.doctorStethoscope:
        _paintStethoscope(canvas, size);
      case GlSplashBrandVariant.coachTeam:
        _paintCoachTeam(canvas, size);
    }
  }

  void _paintPatientHeart(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Heart outline
    final heartPaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.075
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final heart = Path()
      ..moveTo(w * 0.50, h * 0.88)
      ..cubicTo(w * 0.16, h * 0.66, w * 0.08, h * 0.42, w * 0.14, h * 0.25)
      ..cubicTo(w * 0.20, h * 0.10, w * 0.42, h * 0.10, w * 0.50, h * 0.24)
      ..cubicTo(w * 0.58, h * 0.10, w * 0.80, h * 0.10, w * 0.86, h * 0.25)
      ..cubicTo(w * 0.92, h * 0.42, w * 0.84, h * 0.66, w * 0.50, h * 0.88);
    canvas.drawPath(heart, heartPaint);

    // Person head
    final headPaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(w * 0.50, h * 0.36), w * 0.075, headPaint);

    // Stylized raised arms / leaf body
    final bodyPaint = Paint()
      ..color = secondaryColor
      ..style = PaintingStyle.fill;
    final leftArm = Path()
      ..moveTo(w * 0.48, h * 0.82)
      ..quadraticBezierTo(w * 0.44, h * 0.54, w * 0.28, h * 0.42)
      ..quadraticBezierTo(w * 0.42, h * 0.46, w * 0.50, h * 0.56)
      ..close();
    final rightArm = Path()
      ..moveTo(w * 0.52, h * 0.82)
      ..quadraticBezierTo(w * 0.56, h * 0.54, w * 0.72, h * 0.42)
      ..quadraticBezierTo(w * 0.58, h * 0.46, w * 0.50, h * 0.56)
      ..close();
    canvas.drawPath(leftArm, bodyPaint);
    canvas.drawPath(rightArm, bodyPaint);
  }

  void _paintStethoscope(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final stroke = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.075
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final fill = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.fill;

    // Earpieces
    canvas.drawCircle(Offset(w * 0.27, h * 0.14), w * 0.055, fill);
    canvas.drawCircle(Offset(w * 0.59, h * 0.14), w * 0.055, fill);

    // U-shaped headset
    final headset = Path()
      ..moveTo(w * 0.27, h * 0.14)
      ..lineTo(w * 0.24, h * 0.36)
      ..cubicTo(w * 0.24, h * 0.58, w * 0.62, h * 0.58, w * 0.62, h * 0.36)
      ..lineTo(w * 0.59, h * 0.14);
    canvas.drawPath(headset, stroke);

    // Lower tubing loop to chest piece
    final tube = Path()
      ..moveTo(w * 0.43, h * 0.53)
      ..cubicTo(w * 0.43, h * 0.88, w * 0.78, h * 0.88, w * 0.78, h * 0.62)
      ..lineTo(w * 0.78, h * 0.54);
    canvas.drawPath(tube, stroke);

    // Chest piece circle
    canvas.drawCircle(Offset(w * 0.78, h * 0.46), w * 0.11, stroke);
    canvas.drawCircle(
      Offset(w * 0.78, h * 0.46),
      w * 0.04,
      Paint()..color = secondaryColor,
    );
  }

  void _paintCoachTeam(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final sidePaint = Paint()
      ..color = secondaryColor
      ..style = PaintingStyle.fill;
    final centerPaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.fill;

    // Left person
    canvas.drawCircle(Offset(w * 0.24, h * 0.36), w * 0.10, sidePaint);
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTWH(w * 0.08, h * 0.50, w * 0.30, h * 0.28),
        topLeft: Radius.circular(w * 0.14),
        topRight: Radius.circular(w * 0.14),
        bottomLeft: Radius.circular(w * 0.04),
        bottomRight: Radius.circular(w * 0.04),
      ),
      sidePaint,
    );

    // Right person
    canvas.drawCircle(Offset(w * 0.76, h * 0.36), w * 0.10, sidePaint);
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTWH(w * 0.62, h * 0.50, w * 0.30, h * 0.28),
        topLeft: Radius.circular(w * 0.14),
        topRight: Radius.circular(w * 0.14),
        bottomLeft: Radius.circular(w * 0.04),
        bottomRight: Radius.circular(w * 0.04),
      ),
      sidePaint,
    );

    // Center person (in front, slightly larger)
    canvas.drawCircle(Offset(w * 0.50, h * 0.27), w * 0.125, centerPaint);
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTWH(w * 0.30, h * 0.44, w * 0.40, h * 0.36),
        topLeft: Radius.circular(w * 0.18),
        topRight: Radius.circular(w * 0.18),
        bottomLeft: Radius.circular(w * 0.05),
        bottomRight: Radius.circular(w * 0.05),
      ),
      centerPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _BrandMarkPainter oldDelegate) =>
      oldDelegate.variant != variant ||
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.secondaryColor != secondaryColor;
}

import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

import '../../domain/entities/patient_home_summary.dart';

/// Current Glucose card with exact reading, range status pill, and sparkline.
class PatientGlucoseCard extends StatelessWidget {
  /// Creates a [PatientGlucoseCard].
  const PatientGlucoseCard({
    super.key,
    required this.summary,
    required this.onTapLog,
  });

  final PatientHomeSummary summary;
  final VoidCallback onTapLog;

  @override
  Widget build(BuildContext context) {
    final splashTheme = GlSplashThemeExtension.of(context);
    final scheme = Theme.of(context).colorScheme;
    final val = summary.latestGlucoseMgDl;
    final inRange = val != null &&
        val >= summary.targetGlucoseMin &&
        val <= summary.targetGlucoseMax;

    final statusLabel = val == null
        ? 'Tap to log'
        : (inRange
            ? 'In Range'
            : (val < summary.targetGlucoseMin ? 'Low' : 'High'));
    final statusColor = val == null
        ? splashTheme.buttonBackground
        : (inRange ? const Color(0xFF28A745) : scheme.error);

    final recordedAt = summary.latestGlucoseAt?.toLocal();
    final timeLabel = recordedAt == null
        ? '+ Log'
        : '${recordedAt.hour.toString().padLeft(2, '0')}:${recordedAt.minute.toString().padLeft(2, '0')}';

    return InkWell(
      onTap: onTapLog,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              splashTheme.blobColor2.withValues(alpha: 0.95),
              scheme.surface,
            ],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white, width: 1.5),
          boxShadow: [
            BoxShadow(
              color: splashTheme.buttonBackground.withValues(alpha: 0.08),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              children: [
                Icon(Icons.water_drop, size: 18, color: splashTheme.titleColor),
                const SizedBox(width: 6),
                Text(
                  'Current Glucose',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: splashTheme.taglineColor,
                  ),
                ),
                const Spacer(),
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: val == null
                        ? splashTheme.buttonBackground
                        : const Color(0xFF28A745),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  val == null ? timeLabel : 'Live • $timeLabel',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          val == null ? '--' : '${val.round()}',
                          style: TextStyle(
                            fontSize: 38,
                            fontWeight: FontWeight.w800,
                            color: splashTheme.taglineColor,
                            height: 1.0,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'mg/dL',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: splashTheme.taglineColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            val == null ? Icons.add_circle : Icons.check_circle,
                            size: 14,
                            color: statusColor,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            statusLabel,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: statusColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    children: [
                      SizedBox(
                        height: 48,
                        width: double.infinity,
                        child: CustomPaint(
                          painter: _GlucoseSparklinePainter(
                            values: summary.recentGlucoseValues,
                            lineColor: splashTheme.buttonBackground,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Target Range: ${summary.targetGlucoseMin} – ${summary.targetGlucoseMax} mg/dL',
                        style: TextStyle(
                          fontSize: 11.5,
                          color: scheme.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _GlucoseSparklinePainter extends CustomPainter {
  const _GlucoseSparklinePainter({
    required this.values,
    required this.lineColor,
  });

  final List<double> values;
  final Color lineColor;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = lineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;

    if (values.isEmpty) {
      final y = size.height * 0.55;
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        paint..color = lineColor.withValues(alpha: 0.3),
      );
      return;
    }

    final minV = values.reduce((a, b) => a < b ? a : b);
    final maxV = values.reduce((a, b) => a > b ? a : b);
    final span = (maxV - minV).abs() < 1 ? 20.0 : (maxV - minV);

    final path = Path();
    Offset lastPoint = Offset.zero;
    for (var i = 0; i < values.length; i++) {
      final x = values.length == 1
          ? size.width * 0.5
          : (i / (values.length - 1)) * size.width;
      final norm = (values[i] - minV) / span;
      final y = size.height - (norm * size.height * 0.7 + size.height * 0.15);
      final pt = Offset(x, y);
      if (i == 0) {
        path.moveTo(pt.dx, pt.dy);
      } else {
        final prev = lastPoint;
        final cx = (prev.dx + pt.dx) / 2;
        path.cubicTo(cx, prev.dy, cx, pt.dy, pt.dx, pt.dy);
      }
      lastPoint = pt;
    }

    canvas.drawPath(path, paint);
    canvas.drawCircle(lastPoint, 4.5, Paint()..color = lineColor);
    canvas.drawCircle(lastPoint, 2.2, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(covariant _GlucoseSparklinePainter oldDelegate) =>
      oldDelegate.values != values;
}

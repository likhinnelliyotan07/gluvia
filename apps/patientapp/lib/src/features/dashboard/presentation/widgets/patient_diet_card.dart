import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:glconstants/glconstants.dart';
import 'package:gldesign/gldesign.dart';

import '../../domain/entities/patient_home_summary.dart';

/// Mint-green Diet Tracking card with calorie ring, Carbs/Protein/Fats cards,
/// "+ Add Meal" CTA, and salad bowl illustration matching the reference UI.
class PatientDietCard extends StatelessWidget {
  /// Creates a [PatientDietCard].
  const PatientDietCard({
    super.key,
    required this.summary,
    required this.onAddMeal,
    required this.onSetWeightTarget,
  });

  final PatientHomeSummary summary;
  final VoidCallback onAddMeal;
  final VoidCallback onSetWeightTarget;

  @override
  Widget build(BuildContext context) {
    final l10n = GlJsonLocalizations.of(context);
    final consumed = summary.consumedCalories.round();
    final target = summary.targets.targetCalories.round();
    final progress = target > 0 ? (consumed / target).clamp(0.0, 1.0) : 0.0;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFEDF9EF), Color(0xFFD6F3DD)],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFBDE8C7), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF28A745).withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.eco, color: Color(0xFF28A745), size: 28),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.translate('homeDietTitle'),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1B3224),
                      ),
                    ),
                    Text(
                      target > 0
                          ? 'Log your meals & stay on track'
                          : l10n.translate('homeSetWeightPrompt'),
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF3D5847),
                      ),
                    ),
                  ],
                ),
              ),
              FilledButton.icon(
                onPressed: onAddMeal,
                icon: const Icon(Icons.add, size: 16),
                label: const Text('Add Meal'),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF28A745),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                GestureDetector(
                  onTap: target == 0 ? onSetWeightTarget : null,
                  child: _CalorieRing(
                    consumed: consumed,
                    target: target,
                    progress: progress,
                  ),
                ),
                const SizedBox(width: 10),
                _MacroTile(
                  icon: Icons.grain,
                  iconColor: const Color(0xFFD9822B),
                  label: l10n.translate('homeCarbs'),
                  grams: summary.consumedCarbsG.round(),
                  targetGrams: summary.targets.targetCarbsG.round(),
                  percent: 45,
                ),
                const SizedBox(width: 8),
                _MacroTile(
                  icon: Icons.fitness_center,
                  iconColor: const Color(0xFF2667C9),
                  label: l10n.translate('homeProtein'),
                  grams: summary.consumedProteinG.round(),
                  targetGrams: summary.targets.targetProteinG.round(),
                  percent: 25,
                ),
                const SizedBox(width: 8),
                _MacroTile(
                  icon: Icons.water_drop,
                  iconColor: const Color(0xFF8E44AD),
                  label: l10n.translate('homeFat'),
                  grams: summary.consumedFatG.round(),
                  targetGrams: summary.targets.targetFatG.round(),
                  percent: 30,
                ),
                const SizedBox(width: 10),
                ClipOval(
                  child: Image.asset(
                    AssetConstants.dietSaladImage,
                    width: 82,
                    height: 82,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CalorieRing extends StatelessWidget {
  const _CalorieRing({
    required this.consumed,
    required this.target,
    required this.progress,
  });

  final int consumed;
  final int target;
  final double progress;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 86,
      height: 86,
      child: CustomPaint(
        painter: _RingPainter(progress: progress),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.local_fire_department,
                size: 15,
                color: Color(0xFFE67E22),
              ),
              Text(
                '$consumed',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1B3224),
                  height: 1.05,
                ),
              ),
              Text(
                target > 0 ? '/ $target\nkcal' : 'Set\nTarget',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 10,
                  color: Color(0xFF3D5847),
                  height: 1.1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = (size.shortestSide - 10) / 2;
    const stroke = 7.0;

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.fill,
    );
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = const Color(0xFFD1EAD6)
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke,
    );
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      Paint()
        ..color = const Color(0xFF28A745)
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

class _MacroTile extends StatelessWidget {
  const _MacroTile({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.grams,
    required this.targetGrams,
    required this.percent,
  });

  final IconData icon;
  final Color iconColor;
  final String label;
  final int grams;
  final int targetGrams;
  final int percent;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 68,
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Icon(icon, size: 17, color: iconColor),
          const SizedBox(height: 3),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: iconColor,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            targetGrams > 0 ? '${grams}g' : '--',
            style: const TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w800,
              color: Color(0xFF1B3224),
            ),
          ),
          Text(
            targetGrams > 0 ? '/${targetGrams}g' : '($percent%)',
            style: const TextStyle(fontSize: 10, color: Color(0xFF5A6B60)),
          ),
        ],
      ),
    );
  }
}

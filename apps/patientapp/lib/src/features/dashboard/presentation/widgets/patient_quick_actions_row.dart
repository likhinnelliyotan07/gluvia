import 'package:flutter/material.dart';

/// Horizontal strip of 6 quick action cards matching the reference design.
class PatientQuickActionsRow extends StatelessWidget {
  /// Creates a [PatientQuickActionsRow].
  const PatientQuickActionsRow({
    super.key,
    required this.onBookConsultation,
    required this.onViewReports,
    required this.onTrackMeds,
    required this.onLogActivity,
    required this.onTrackWeight,
    required this.onWaterTracker,
  });

  final VoidCallback onBookConsultation;
  final VoidCallback onViewReports;
  final VoidCallback onTrackMeds;
  final VoidCallback onLogActivity;
  final VoidCallback onTrackWeight;
  final VoidCallback onWaterTracker;

  @override
  Widget build(BuildContext context) {
    final items = [
      (
        'Book\nConsultation',
        Icons.calendar_month,
        const Color(0xFF2667C9),
        const Color(0xFFEEF4FF),
        onBookConsultation,
      ),
      (
        'View\nReports',
        Icons.bar_chart_rounded,
        const Color(0xFF7B4CE2),
        const Color(0xFFF3EDFF),
        onViewReports,
      ),
      (
        'Track\nMeds',
        Icons.medication_outlined,
        const Color(0xFF28A745),
        const Color(0xFFE9F9ED),
        onTrackMeds,
      ),
      (
        'Log\nActivity',
        Icons.directions_run,
        const Color(0xFFE67E22),
        const Color(0xFFFFF2E8),
        onLogActivity,
      ),
      (
        'Track\nWeight',
        Icons.monitor_weight_outlined,
        const Color(0xFF2667C9),
        const Color(0xFFEAF3FF),
        onTrackWeight,
      ),
      (
        'Water\nTracker',
        Icons.water_drop_outlined,
        const Color(0xFF00A8CC),
        const Color(0xFFE6F8FC),
        onWaterTracker,
      ),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) const SizedBox(width: 8),
            InkWell(
              onTap: items[i].$5,
              borderRadius: BorderRadius.circular(14),
              child: Container(
                width: 78,
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
                decoration: BoxDecoration(
                  color: items[i].$4,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.white, width: 1.2),
                ),
                child: Column(
                  children: [
                    Icon(items[i].$2, size: 24, color: items[i].$3),
                    const SizedBox(height: 6),
                    Text(
                      items[i].$1,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1B2430),
                        height: 1.15,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

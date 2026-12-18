import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';
import 'package:glutils/glutils.dart';

import '../../domain/entities/glucose_reading.dart';

/// Summary card for the latest glucose reading.
class GlucoseSummaryCard extends StatelessWidget {
  /// Creates the card.
  const GlucoseSummaryCard({
    super.key,
    required this.reading,
    required this.unitLabel,
  });

  /// The reading to summarize.
  final GlucoseReading reading;

  /// Localized unit label (e.g. mg/dL).
  final String unitLabel;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final palette = context.glPalette;
    final locale = Localizations.localeOf(context).toString();
    final rangeColor = switch (reading.range) {
      GlucoseRange.low => palette.glucoseLow,
      GlucoseRange.inRange => palette.glucoseInRange,
      GlucoseRange.high => palette.glucoseHigh,
    };
    return GlCard(
      child: Row(
        children: [
          Container(
            width: GlSizes.iconSm,
            height: GlSizes.iconSm,
            decoration:
                BoxDecoration(color: rangeColor, shape: BoxShape.circle),
          ),
          const SizedBox(width: GlSpacing.md),
          Text(
            GlNumberFormatter.decimal(
              reading.valueMgDl,
              locale: locale,
            ),
            style: textTheme.headlineMedium,
          ),
          const SizedBox(width: GlSpacing.sm),
          Text(unitLabel, style: textTheme.bodySmall),
          const Spacer(),
          Text(
            GlDateFormatter.formatTime(
              reading.recordedAt,
              locale: locale,
            ),
            style: textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

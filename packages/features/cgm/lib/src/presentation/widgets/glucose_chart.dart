import 'package:flutter/material.dart';
import 'package:glui/glui.dart';

import '../../domain/entities/glucose_reading.dart';

/// Glucose trend chart placeholder.
///
/// TODO(cgm): render readings with a charting approach (custom painter or
/// a chart library); the frame styling already uses Gluvia tokens.
class GlucoseChart extends StatelessWidget {
  /// Creates the chart.
  const GlucoseChart({super.key, required this.readings});

  /// The readings to plot.
  final List<GlucoseReading> readings;

  @override
  Widget build(BuildContext context) {
    return GlChart(
      child: Center(
        child: Text(
          '${readings.length}',
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
    );
  }
}

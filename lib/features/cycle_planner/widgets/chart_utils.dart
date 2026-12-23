import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

/// Pontos (x em semanas) dentro da janela [fromWeek, toWeek].
List<FlSpot> buildSpots(
  List<double> timesDays,
  List<num> values,
  double fromWeek,
  double toWeek,
) {
  final spots = <FlSpot>[];
  for (var i = 0; i < timesDays.length; i++) {
    final x = timesDays[i] / 7;
    if (x < fromWeek || x > toWeek) continue;
    spots.add(FlSpot(x, values[i].toDouble()));
  }
  return spots;
}

/// Intervalo "redondo" (1, 2, 5 × 10^n) para ~4 divisões.
double niceInterval(double maxValue) {
  if (maxValue <= 0) return 1;
  final raw = maxValue / 4;
  final magnitude = math.pow(10, (math.log(raw) / math.ln10).floor()).toDouble();
  final normalized = raw / magnitude;
  final step = normalized <= 1
      ? 1
      : normalized <= 2
          ? 2
          : normalized <= 5
              ? 5
              : 10;
  return step * magnitude;
}

String compactNumber(double v) {
  if (v.abs() >= 1000) {
    final k = v / 1000;
    final text = k == k.roundToDouble() ? k.toStringAsFixed(0) : k.toStringAsFixed(1);
    return '${text}k';
  }
  return v.toStringAsFixed(0);
}

FlTitlesData buildTitles(
  BuildContext context, {
  required double xInterval,
  required double yInterval,
}) {
  final style = Theme.of(context).textTheme.labelSmall;
  return FlTitlesData(
    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
    bottomTitles: AxisTitles(
      sideTitles: SideTitles(
        showTitles: true,
        reservedSize: 24,
        interval: xInterval,
        getTitlesWidget: (value, meta) {
          if (value != value.roundToDouble()) return const SizedBox.shrink();
          return SideTitleWidget(
            meta: meta,
            child: Text(value.toInt().toString(), style: style),
          );
        },
      ),
    ),
    leftTitles: AxisTitles(
      sideTitles: SideTitles(
        showTitles: true,
        reservedSize: 40,
        interval: yInterval,
        getTitlesWidget: (value, meta) => SideTitleWidget(
          meta: meta,
          child: Text(compactNumber(value), style: style),
        ),
      ),
    ),
  );
}

FlGridData buildGrid(BuildContext context, {required double yInterval}) {
  final color = Theme.of(context).colorScheme.outlineVariant.withValues(alpha: 0.5);
  return FlGridData(
    show: true,
    horizontalInterval: yInterval,
    getDrawingHorizontalLine: (_) => FlLine(color: color, strokeWidth: 0.6),
    getDrawingVerticalLine: (_) => FlLine(color: color, strokeWidth: 0.4),
  );
}

VerticalLine markerLine(double x, Color color, String label) {
  return VerticalLine(
    x: x,
    color: color,
    strokeWidth: 1,
    dashArray: const <int>[6, 4],
    label: VerticalLineLabel(
      show: true,
      alignment: Alignment.topLeft,
      style: TextStyle(fontSize: 10, color: color, fontWeight: FontWeight.w600),
      labelResolver: (_) => label,
    ),
  );
}

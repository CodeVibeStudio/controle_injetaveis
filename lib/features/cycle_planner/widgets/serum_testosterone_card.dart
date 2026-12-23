import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import 'package:controle_injetaveis/i18n/translations.g.dart';

import '../l10n/cycle_format.dart';
import '../l10n/cycle_texts.dart';
import '../models/simulation_result.dart';
import 'chart_utils.dart';

class SerumTestosteroneCard extends StatefulWidget {
  const SerumTestosteroneCard({
    super.key,
    required this.result,
    required this.sensitivityPct,
    required this.onSensitivityChanged,
  });

  final SimulationResult result;
  final int sensitivityPct;
  final ValueChanged<int> onSensitivityChanged;

  @override
  State<SerumTestosteroneCard> createState() => _SerumTestosteroneCardState();
}

class _SerumTestosteroneCardState extends State<SerumTestosteroneCard> {
  late double _dragValue = widget.sensitivityPct.toDouble();

  @override
  void didUpdateWidget(covariant SerumTestosteroneCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.sensitivityPct != widget.sensitivityPct) {
      _dragValue = widget.sensitivityPct.toDouble();
    }
  }

  String _signed(double v) {
    final n = v.round();
    return n > 0 ? '+$n' : '$n';
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final tr = t.cyclePlanner.charts;
    final serum = widget.result.serum;
    final times = widget.result.chart.timesDays;
    final totalWeeks = widget.result.config.totalChartWeeks.toDouble();

    if (serum == null) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(tr.serumTitle, style: text.titleMedium),
              const SizedBox(height: 8),
              Text(tr.serumNoBase,
                  style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant)),
            ],
          ),
        ),
      );
    }

    final realColor = Colors.blueAccent;
    final ecliaColor = Colors.orangeAccent;
    final bandColor = Colors.cyanAccent.withValues(alpha: 0.18);

    final maxBand = serum.max.isEmpty ? 1000 : serum.max.reduce(math.max);
    final maxY = math.max(1000.0, maxBand * 1.1);
    final yInterval = niceInterval(maxY);

    final bars = <LineChartBarData>[
      LineChartBarData(
        spots: buildSpots(times, serum.min, 0, totalWeeks),
        barWidth: 0,
        color: Colors.transparent,
        dotData: const FlDotData(show: false),
      ),
      LineChartBarData(
        spots: buildSpots(times, serum.max, 0, totalWeeks),
        barWidth: 0,
        color: Colors.transparent,
        dotData: const FlDotData(show: false),
      ),
      LineChartBarData(
        spots: buildSpots(times, serum.real, 0, totalWeeks),
        barWidth: 2.2,
        color: realColor,
        dotData: const FlDotData(show: false),
      ),
      if (serum.hasCrossReactivity)
        LineChartBarData(
          spots: buildSpots(times, serum.withCrossReactivity, 0, totalWeeks),
          barWidth: 1.6,
          color: ecliaColor,
          dashArray: const <int>[5, 4],
          dotData: const FlDotData(show: false),
        ),
    ];

    final markers = <VerticalLine>[
      markerLine(
          widget.result.config.maxEndWeek.toDouble(), Colors.amber, tr.endOfCycle),
    ];
    final tpcDays = widget.result.summary.daysUntilTpc;
    if (tpcDays != null) {
      markers.add(markerLine(tpcDays / 7, Colors.teal, tr.tpcStart));
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(tr.serumTitle, style: text.titleMedium),
            const SizedBox(height: 12),
            Text(tr.sensitivityTitle, style: text.labelLarge),
            Text(tr.sensitivityHelp,
                style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant)),
            Row(
              children: <Widget>[
                Expanded(
                  child: Slider(
                    value: _dragValue,
                    min: -50,
                    max: 50,
                    divisions: 10,
                    label: '${_signed(_dragValue)}%',
                    onChanged: (v) => setState(() => _dragValue = v),
                    onChangeEnd: (v) => widget.onSensitivityChanged(v.round()),
                  ),
                ),
                SizedBox(
                  width: 56,
                  child: Text(
                    tr.sensitivityValue(pct: _signed(_dragValue)),
                    textAlign: TextAlign.end,
                    style: text.labelLarge,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            _StatsBlock(
              title: tr.lcms,
              color: realColor,
              peak: serum.stablePeak,
              average: serum.stableAverage,
              trough: serum.stableTrough,
            ),
            const SizedBox(height: 8),
            _StatsBlock(
              title: tr.immunoassay,
              color: ecliaColor,
              peak: serum.peakCross,
              average: serum.averageCross,
              trough: serum.troughCross,
              note: serum.hasCrossReactivity
                  ? tr.crossReactivity(
                      pct: serum.crossDiffPct,
                      names: serum.crossCompounds
                          .map((c) => '${c.name}: ${crossLevelLabel(c.level)}')
                          .join(', '),
                    )
                  : tr.noCrossReactivity,
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 260,
              child: LineChart(
                LineChartData(
                  minX: 0,
                  maxX: totalWeeks,
                  minY: 0,
                  maxY: maxY,
                  clipData: const FlClipData.all(),
                  borderData: FlBorderData(show: false),
                  gridData: buildGrid(context, yInterval: yInterval),
                  titlesData: buildTitles(
                    context,
                    xInterval: totalWeeks > 24 ? 4 : (totalWeeks > 12 ? 2 : 1),
                    yInterval: yInterval,
                  ),
                  rangeAnnotations: RangeAnnotations(
                    horizontalRangeAnnotations: <HorizontalRangeAnnotation>[
                      HorizontalRangeAnnotation(
                        y1: 300,
                        y2: 900,
                        color: Colors.green.withValues(alpha: 0.12),
                      ),
                    ],
                  ),
                  betweenBarsData: <BetweenBarsData>[
                    BetweenBarsData(fromIndex: 0, toIndex: 1, color: bandColor),
                  ],
                  lineBarsData: bars,
                  extraLinesData: ExtraLinesData(verticalLines: markers),
                  lineTouchData: LineTouchData(
                    touchTooltipData: LineTouchTooltipData(
                      getTooltipItems: (spots) => spots
                          .map<LineTooltipItem?>((s) => s.barIndex < 2
                              ? null
                              : LineTooltipItem(
                                  '${s.y.round()} ng/dL',
                                  TextStyle(
                                    color: s.bar.color ?? Colors.white,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12,
                                  ),
                                ))
                          .toList(),
                    ),
                  ),
                ),
              ),
            ),
            Center(child: Text(tr.weeks, style: text.labelSmall)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 12,
              runSpacing: 4,
              children: <Widget>[
                _LegendDot(color: realColor, label: tr.lcms),
                _LegendDot(color: Colors.cyanAccent, label: tr.variability),
                if (serum.hasCrossReactivity)
                  _LegendDot(color: ecliaColor, label: tr.immunoassay),
                _LegendDot(color: Colors.green, label: tr.physiologicalRange),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatsBlock extends StatelessWidget {
  const _StatsBlock({
    required this.title,
    required this.color,
    required this.peak,
    required this.average,
    required this.trough,
    this.note,
  });

  final String title;
  final Color color;
  final int peak;
  final int average;
  final int trough;
  final String? note;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final tr = t.cyclePlanner.charts;

    Widget tile(String label, int value) {
      return Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(label, style: text.labelSmall),
            Text('~${CycleFormat.number(value, decimals: 0)} ng/dL',
                style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
          ],
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: color.withValues(alpha: 0.6)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(title, style: text.labelLarge?.copyWith(color: color)),
          const SizedBox(height: 6),
          Row(
            children: <Widget>[
              tile(tr.peak, peak),
              tile(tr.stableAverage, average),
              tile(tr.trough, trough),
            ],
          ),
          if (note != null) ...<Widget>[
            const SizedBox(height: 6),
            Text(note!,
                style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant)),
          ],
        ],
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Flexible(
          child: Text(label, style: Theme.of(context).textTheme.labelSmall),
        ),
      ],
    );
  }
}

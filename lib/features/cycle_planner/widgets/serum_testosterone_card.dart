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
              Text(
                tr.serumNoBase,
                style: text.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      );
    }

    const realColor = Color(0xFF2DD4BF);
    const ecliaColor = Color(0xFFF59E0B);
    final bandColor = const Color(0xFF38BDF8).withValues(alpha: 0.16);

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
        widget.result.config.maxEndWeek.toDouble(),
        Colors.amber,
        tr.endOfCycle,
      ),
    ];
    final tpcDays = widget.result.summary.daysUntilTpc;
    if (tpcDays != null) {
      markers.add(markerLine(tpcDays / 7, Colors.teal, tr.tpcStart));
    }

    final copy = _SerumCopy.current();
    final sensRounded = _dragValue.round();
    final sensBadge = sensRounded == 0
        ? copy.defaultSensBadge
        : tr.sensitivityValue(pct: _signed(_dragValue));

    final lcmsCard = _StatsBlock(
      title: tr.lcms,
      badge: copy.noCrossBadge,
      color: realColor,
      peak: serum.stablePeak,
      average: serum.stableAverage,
      trough: serum.stableTrough,
    );

    final ecliaCard = _StatsBlock(
      title: tr.immunoassay,
      badge: serum.hasCrossReactivity
          ? '+${CycleFormat.number(serum.crossDiffAverage, decimals: 0)} ng/dL (+${serum.crossDiffPct}%)'
          : copy.noCrossBadge,
      color: ecliaColor,
      peak: serum.peakCross,
      average: serum.averageCross,
      trough: serum.troughCross,
    );

    final physioLine = HorizontalLine(
      y: 900,
      color: const Color(0xFF10B981).withValues(alpha: 0.45),
      strokeWidth: 1,
      dashArray: const <int>[4, 4],
      label: HorizontalLineLabel(
        show: true,
        alignment: Alignment.topRight,
        padding: const EdgeInsets.only(right: 6, bottom: 2),
        style: const TextStyle(
          color: Color(0xFF34D399),
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
        ),
        labelResolver: (_) => tr.physiologicalRange,
      ),
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(tr.serumTitle, style: text.titleMedium),
            const SizedBox(height: 4),
            Text(
              '${copy.oscillationPrefix}: ${serum.oscillationPct}%',
              style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF0B1220),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFF1E293B)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              tr.sensitivityTitle,
                              style: text.labelLarge?.copyWith(
                                color: const Color(0xFFE2E8F0),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              tr.sensitivityHelp,
                              style: text.bodySmall?.copyWith(
                                color: const Color(0xFF94A3B8),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF59E0B)
                              .withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: const Color(0xFFF59E0B)
                                .withValues(alpha: 0.5),
                          ),
                        ),
                        child: Text(
                          sensBadge,
                          style: const TextStyle(
                            color: Color(0xFFFBBF24),
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Stack(
                    alignment: Alignment.center,
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Container(
                          height: 8,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            gradient: const LinearGradient(
                              colors: <Color>[
                                Color(0xFF10B981),
                                Color(0xFFF59E0B),
                                Color(0xFFEF4444),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          activeTrackColor: Colors.transparent,
                          inactiveTrackColor: Colors.transparent,
                          activeTickMarkColor: Colors.transparent,
                          inactiveTickMarkColor: Colors.transparent,
                          thumbColor: Colors.white,
                          overlayColor: const Color(0xFF2DD4BF)
                              .withValues(alpha: 0.18),
                        ),
                        child: Slider(
                          value: _dragValue,
                          min: -50,
                          max: 50,
                          divisions: 10,
                          label: '${_signed(_dragValue)}%',
                          onChanged: (v) => setState(() => _dragValue = v),
                          onChangeEnd: (v) =>
                              widget.onSensitivityChanged(v.round()),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Text(
                          copy.lessSensitive,
                          style: const TextStyle(
                            color: Color(0xFF34D399),
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          copy.defaultShort,
                          style: const TextStyle(
                            color: Color(0xFF94A3B8),
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          copy.moreSensitive,
                          style: const TextStyle(
                            color: Color(0xFFF87171),
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth >= 540) {
                  return IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        Expanded(child: lcmsCard),
                        const SizedBox(width: 10),
                        Expanded(child: ecliaCard),
                      ],
                    ),
                  );
                }
                return Column(
                  children: <Widget>[
                    lcmsCard,
                    const SizedBox(height: 8),
                    ecliaCard,
                  ],
                );
              },
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: serum.hasCrossReactivity
                    ? const Color(0xFFF59E0B).withValues(alpha: 0.10)
                    : const Color(0xFF10B981).withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: serum.hasCrossReactivity
                      ? const Color(0xFFF59E0B).withValues(alpha: 0.45)
                      : const Color(0xFF10B981).withValues(alpha: 0.35),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Icon(
                    serum.hasCrossReactivity
                        ? Icons.science_outlined
                        : Icons.check_circle_outline_rounded,
                    size: 18,
                    color: serum.hasCrossReactivity
                        ? const Color(0xFFFBBF24)
                        : const Color(0xFF34D399),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        if (serum.hasCrossReactivity) ...<Widget>[
                          Text(
                            copy.crossAlertTitle,
                            style: const TextStyle(
                              color: Color(0xFFFBBF24),
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                        ],
                        Text(
                          serum.hasCrossReactivity
                              ? tr.crossReactivity(
                                  pct: serum.crossDiffPct,
                                  names: serum.crossCompounds
                                      .map(
                                        (c) =>
                                            '${c.name}: ${crossLevelLabel(c.level)}',
                                      )
                                      .join(', '),
                                )
                              : tr.noCrossReactivity,
                          style: text.bodySmall?.copyWith(
                            color: const Color(0xFFE2E8F0),
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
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
                        color: const Color(0xFF10B981).withValues(alpha: 0.14),
                      ),
                    ],
                  ),
                  betweenBarsData: <BetweenBarsData>[
                    BetweenBarsData(fromIndex: 0, toIndex: 1, color: bandColor),
                  ],
                  lineBarsData: bars,
                  extraLinesData: ExtraLinesData(
                    verticalLines: markers,
                    horizontalLines: <HorizontalLine>[physioLine],
                  ),
                  lineTouchData: LineTouchData(
                    touchTooltipData: LineTouchTooltipData(
                      fitInsideHorizontally: true,
                      fitInsideVertically: true,
                      getTooltipItems: (spots) => spots
                          .map<LineTooltipItem?>(
                            (s) => s.barIndex < 2
                                ? null
                                : LineTooltipItem(
                                    '${s.y.round()} ng/dL',
                                    TextStyle(
                                      color: s.bar.color ?? Colors.white,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 12,
                                    ),
                                  ),
                          )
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
                _LegendDot(
                  color: const Color(0xFF38BDF8),
                  label: tr.variability,
                ),
                if (serum.hasCrossReactivity)
                  _LegendDot(color: ecliaColor, label: tr.immunoassay),
                _LegendDot(
                  color: const Color(0xFF10B981),
                  label: tr.physiologicalRange,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SerumCopy {
  const _SerumCopy({
    required this.oscillationPrefix,
    required this.defaultSensBadge,
    required this.lessSensitive,
    required this.defaultShort,
    required this.moreSensitive,
    required this.noCrossBadge,
    required this.crossAlertTitle,
  });

  final String oscillationPrefix;
  final String defaultSensBadge;
  final String lessSensitive;
  final String defaultShort;
  final String moreSensitive;
  final String noCrossBadge;
  final String crossAlertTitle;

  static _SerumCopy current() {
    switch (LocaleSettings.currentLocale.languageCode) {
      case 'en':
        return const _SerumCopy(
          oscillationPrefix: 'Steady peak-trough oscillation',
          defaultSensBadge: '0% • Average',
          lessSensitive: '-50% (Lower)',
          defaultShort: '0% (Default)',
          moreSensitive: '+50% (Higher)',
          noCrossBadge: 'No cross-reactivity',
          crossAlertTitle:
              'Lab Assay Cross-Reactivity Alert (ECLIA vs LC-MS/MS)',
        );
      case 'es':
        return const _SerumCopy(
          oscillationPrefix: 'Oscilación pico-valle estable',
          defaultSensBadge: '0% • Media',
          lessSensitive: '-50% (Menor)',
          defaultShort: '0% (Estándar)',
          moreSensitive: '+50% (Mayor)',
          noCrossBadge: 'Sin reacción cruzada',
          crossAlertTitle: 'Atención a la Reacción Cruzada (ECLIA vs LC-MS/MS)',
        );
      default:
        return const _SerumCopy(
          oscillationPrefix: 'Oscilação pico-vale estável',
          defaultSensBadge: '0% • Padrão',
          lessSensitive: '-50% (Menos)',
          defaultShort: '0% (Padrão)',
          moreSensitive: '+50% (Mais)',
          noCrossBadge: 'Sem reação cruzada',
          crossAlertTitle:
              'Atenção à Reação Cruzada em Exames (ECLIA vs LC-MS/MS)',
        );
    }
  }
}

class _StatsBlock extends StatelessWidget {
  const _StatsBlock({
    required this.title,
    required this.badge,
    required this.color,
    required this.peak,
    required this.average,
    required this.trough,
  });

  final String title;
  final String badge;
  final Color color;
  final int peak;
  final int average;
  final int trough;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final tr = t.cyclePlanner.charts;

    Widget tile(String label, int value) {
      return Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              label,
              style: text.labelSmall?.copyWith(color: const Color(0xFF94A3B8)),
            ),
            const SizedBox(height: 2),
            Text(
              '~${CycleFormat.number(value, decimals: 0)} ng/dL',
              style: text.bodyMedium?.copyWith(
                fontWeight: FontWeight.w800,
                color: const Color(0xFFE2E8F0),
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF0B1220),
        border: Border.all(color: color.withValues(alpha: 0.45)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  title,
                  style: text.labelLarge?.copyWith(
                    color: color,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  badge,
                  style: TextStyle(
                    color: color,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: <Widget>[
              tile(tr.peak, peak),
              tile(tr.stableAverage, average),
              tile(tr.trough, trough),
            ],
          ),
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

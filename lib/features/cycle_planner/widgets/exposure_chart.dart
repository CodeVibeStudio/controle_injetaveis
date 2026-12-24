import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import 'package:controle_injetaveis/i18n/translations.g.dart';

import '../l10n/cycle_format.dart';
import '../models/simulation_result.dart';
import 'chart_utils.dart';

const String _totalId = '__total__';

class ExposureChart extends StatefulWidget {
  const ExposureChart({super.key, required this.result});

  final SimulationResult result;

  @override
  State<ExposureChart> createState() => _ExposureChartState();
}

class _ExposureChartState extends State<ExposureChart> {
  final Set<String> _hidden = <String>{};
  late RangeValues _range;

  double get _maxWeeks => widget.result.config.totalChartWeeks.toDouble();

  @override
  void initState() {
    super.initState();
    _range = RangeValues(0, _maxWeeks);
  }

  @override
  void didUpdateWidget(covariant ExposureChart oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.result.config.totalChartWeeks !=
        widget.result.config.totalChartWeeks) {
      _range = RangeValues(0, _maxWeeks);
    }
  }

  void _toggle(String id) {
    setState(() {
      if (!_hidden.remove(id)) _hidden.add(id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final chart = widget.result.chart;
    final config = widget.result.config;
    final tr = t.cyclePlanner.charts;
    final totalColor = scheme.primary;

    final bars = <LineChartBarData>[];
    final barLabels = <String>[];
    for (final s in chart.series) {
      if (_hidden.contains(s.id) || chart.series.length < 2) continue;
      barLabels.add(s.label);
      bars.add(
        LineChartBarData(
          spots: buildSpots(
            chart.timesDays,
            s.values,
            _range.start,
            _range.end,
          ),
          color: CycleFormat.hex(s.colorHex),
          barWidth: 1.8,
          isCurved: false,
          dotData: const FlDotData(show: false),
        ),
      );
    }
    if (!_hidden.contains(_totalId)) {
      barLabels.add(tr.totalStacked);
      bars.add(
        LineChartBarData(
          spots: buildSpots(
            chart.timesDays,
            chart.totalExposure,
            _range.start,
            _range.end,
          ),
          color: totalColor,
          barWidth: 2.4,
          isCurved: false,
          dotData: const FlDotData(show: false),
          belowBarData: BarAreaData(
            show: true,
            color: totalColor.withValues(alpha: 0.12),
          ),
        ),
      );
    }

    final maxY = chart.peakTotalMg <= 0 ? 100.0 : chart.peakTotalMg * 1.15;
    final yInterval = niceInterval(maxY);
    final span = _range.end - _range.start;
    final xInterval = span > 24 ? 4.0 : (span > 12 ? 2.0 : 1.0);

    final markers = <VerticalLine>[];
    final endWeek = config.maxEndWeek.toDouble();
    if (endWeek >= _range.start && endWeek <= _range.end) {
      markers.add(markerLine(endWeek, Colors.amber, tr.endOfCycle));
    }
    final tpcDays = widget.result.summary.daysUntilTpc;
    if (tpcDays != null) {
      final tpcWeek = tpcDays / 7;
      if (tpcWeek >= _range.start && tpcWeek <= _range.end) {
        markers.add(markerLine(tpcWeek, Colors.teal, tr.tpcStart));
      }
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(tr.exposureTitle, style: text.titleMedium),
            const SizedBox(height: 4),
            Text(
              tr.exposureHint,
              style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: <Widget>[
                for (final s in chart.series)
                  _LegendChip(
                    color: CycleFormat.hex(s.colorHex),
                    label:
                        '${s.label} (${tr.peakMg(mg: CycleFormat.number(s.peakMg, decimals: 1))})',
                    active: !_hidden.contains(s.id),
                    onTap: () => _toggle(s.id),
                  ),
                _LegendChip(
                  color: totalColor,
                  label:
                      '${tr.totalStacked} (${tr.peakMg(mg: CycleFormat.number(chart.peakTotalMg, decimals: 1))})',
                  active: !_hidden.contains(_totalId),
                  onTap: () => _toggle(_totalId),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 260,
              child: LineChart(
                LineChartData(
                  minX: _range.start,
                  maxX: _range.end,
                  minY: 0,
                  maxY: maxY,
                  clipData: const FlClipData.all(),
                  borderData: FlBorderData(show: false),
                  gridData: buildGrid(context, yInterval: yInterval),
                  titlesData: buildTitles(
                    context,
                    xInterval: xInterval,
                    yInterval: yInterval,
                  ),
                  lineBarsData: bars,
                  extraLinesData: ExtraLinesData(verticalLines: markers),
                  lineTouchData: LineTouchData(
                    touchTooltipData: LineTouchTooltipData(
                      fitInsideHorizontally: true,
                      fitInsideVertically: true,
                      getTooltipItems: (spots) {
                        final lang = LocaleSettings.currentLocale.languageCode;
                        final wk = lang == 'en' ? 'Wk' : 'Sem.';
                        return <LineTooltipItem>[
                          for (var i = 0; i < spots.length; i++)
                            LineTooltipItem(
                              i == 0
                                  ? '$wk ${CycleFormat.number(spots[i].x, decimals: 1)} (${(spots[i].x * 7).round()} d)\n'
                                  : '',
                              const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 11.5,
                              ),
                              textAlign: TextAlign.left,
                              children: <TextSpan>[
                                TextSpan(
                                  text:
                                      '${spots[i].barIndex < barLabels.length ? barLabels[spots[i].barIndex] : tr.totalStacked}: ${CycleFormat.number(spots[i].y, decimals: 1)} mg',
                                  style: TextStyle(
                                    color: spots[i].bar.color ?? Colors.white,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 11.5,
                                  ),
                                ),
                              ],
                            ),
                        ];
                      },
                    ),
                  ),
                ),
              ),
            ),
            Center(child: Text(tr.weeks, style: text.labelSmall)),
            const SizedBox(height: 8),
            Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    tr.zoom(from: _range.start.round(), to: _range.end.round()),
                    style: text.labelMedium,
                  ),
                ),
                TextButton(
                  onPressed: () =>
                      setState(() => _range = RangeValues(0, _maxWeeks)),
                  child: Text(tr.resetZoom),
                ),
              ],
            ),
            RangeSlider(
              values: _range,
              min: 0,
              max: _maxWeeks,
              divisions: config.totalChartWeeks,
              labels: RangeLabels(
                _range.start.round().toString(),
                _range.end.round().toString(),
              ),
              onChanged: (v) {
                if (v.end - v.start >= 2) setState(() => _range = v);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _LegendChip extends StatelessWidget {
  const _LegendChip({
    required this.color,
    required this.label,
    required this.active,
    required this.onTap,
  });

  final Color color;
  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      showCheckmark: false,
      selected: active,
      onSelected: (_) => onTap(),
      avatar: CircleAvatar(
        radius: 6,
        backgroundColor: active ? color : color.withValues(alpha: 0.3),
      ),
      label: Text(label, style: Theme.of(context).textTheme.labelSmall),
      visualDensity: VisualDensity.compact,
    );
  }
}

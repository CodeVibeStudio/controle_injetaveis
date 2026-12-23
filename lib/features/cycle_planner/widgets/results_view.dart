import 'package:flutter/material.dart';

import 'package:controle_injetaveis/i18n/translations.g.dart';

import '../controllers/cycle_planner_controller.dart';
import '../l10n/cycle_format.dart';
import '../l10n/cycle_texts.dart';
import '../models/simulation_result.dart';
import 'exposure_chart.dart';
import 'serum_testosterone_card.dart';

class ResultsView extends StatelessWidget {
  const ResultsView({super.key, required this.controller});

  final CyclePlannerController controller;

  @override
  Widget build(BuildContext context) {
    final result = controller.result;
    if (result == null) return const _EmptyResultCard();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (controller.isStale) const _StaleBanner(),
        _SummaryCard(result: result),
        const SizedBox(height: 12),
        _RiskCard(heuristic: result.heuristic),
        const SizedBox(height: 12),
        _FlagsCard(heuristic: result.heuristic),
        const SizedBox(height: 12),
        ExposureChart(result: result),
        const SizedBox(height: 12),
        SerumTestosteroneCard(
          result: result,
          sensitivityPct: controller.sensitivityPct,
          onSensitivityChanged: controller.setSensitivity,
        ),
        const SizedBox(height: 12),
        _RunsCard(result: result),
      ],
    );
  }
}

class _EmptyResultCard extends StatelessWidget {
  const _EmptyResultCard();

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: <Widget>[
            Icon(Icons.show_chart, size: 40, color: scheme.primary),
            const SizedBox(height: 12),
            Text(t.cyclePlanner.emptyResult.title,
                style: text.titleMedium, textAlign: TextAlign.center),
            const SizedBox(height: 8),
            Text(
              t.cyclePlanner.emptyResult.body,
              textAlign: TextAlign.center,
              style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}

class _StaleBanner extends StatelessWidget {
  const _StaleBanner();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: scheme.tertiaryContainer,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: <Widget>[
          Icon(Icons.info_outline, size: 20, color: scheme.onTertiaryContainer),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              t.cyclePlanner.emptyResult.stale,
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: scheme.onTertiaryContainer),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Expanded(
            flex: 4,
            child: Text(label,
                style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant)),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 6,
            child: Text(value,
                textAlign: TextAlign.end,
                style: text.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.result});

  final SimulationResult result;

  @override
  Widget build(BuildContext context) {
    final tr = t.cyclePlanner.summary;
    final c = result.config;
    final s = result.summary;

    final halfLifeValue = s.longestHalfLifeName == null
        ? '—'
        : (s.longestHalfLifeScExtended
            ? tr.longestHalfLifeScValue(
                name: s.longestHalfLifeName!,
                days: CycleFormat.number(s.longestHalfLifeDays))
            : tr.longestHalfLifeValue(
                name: s.longestHalfLifeName!,
                days: CycleFormat.number(s.longestHalfLifeDays)));

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(tr.title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            _InfoRow(
              label: tr.profileRoute,
              value: tr.profileRouteValue(
                sex: sexLabel(c.sex),
                weight: CycleFormat.number(c.weightKg, decimals: 1),
                route: routeLabel(c.route),
              ),
            ),
            const Divider(height: 1),
            _InfoRow(
              label: tr.period,
              value: tr.periodValue(
                start: CycleFormat.date(c.startDate),
                end: CycleFormat.date(c.endDate),
              ),
            ),
            const Divider(height: 1),
            _InfoRow(
              label: tr.peakWeeklyDose,
              value: tr.peakWeeklyDoseValue(
                mg: CycleFormat.number(s.peakWeeklyDose),
                perKg: CycleFormat.number(s.weeklyDosePerKg),
              ),
            ),
            const Divider(height: 1),
            _InfoRow(
              label: tr.oscillation,
              value: tr.oscillationValue(pct: s.cycleOscillationPct),
            ),
            const Divider(height: 1),
            _InfoRow(
              label: tr.totalApplications,
              value: tr.totalApplicationsValue(
                injections: s.totalInjections,
                orals: s.totalOralDoses,
                total: s.totalApplications,
              ),
            ),
            const Divider(height: 1),
            _InfoRow(label: tr.longestHalfLife, value: halfLifeValue),
            const Divider(height: 1),
            _InfoRow(label: tr.tpcStart, value: tpcDateLabel(s, c.sex)),
            const Divider(height: 1),
            _InfoRow(
              label: tr.indexes,
              value: tr.indexesValue(
                suppression: CycleFormat.number(s.suppressionIndex),
                liver: CycleFormat.number(s.liverStress),
              ),
            ),
            const Divider(height: 1),
            _InfoRow(
              label: tr.peakExposure,
              value: tr.peakExposureValue(
                  mg: CycleFormat.number(s.peakTotalMg, decimals: 1)),
            ),
          ],
        ),
      ),
    );
  }
}

class _RiskCard extends StatelessWidget {
  const _RiskCard({required this.heuristic});

  final HeuristicResult heuristic;

  @override
  Widget build(BuildContext context) {
    final tr = t.cyclePlanner.risk;
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final levelColor = CycleFormat.hex(heuristic.colorHex);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(tr.title, style: text.titleMedium),
            const SizedBox(height: 12),
            Row(
              children: <Widget>[
                Container(
                  width: 72,
                  height: 72,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: levelColor, width: 4),
                  ),
                  child: Text(
                    '${heuristic.total}',
                    style: text.headlineSmall?.copyWith(
                      color: levelColor,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    tr.scoreLabel(
                      level: riskLevelLabel(heuristic.level),
                      score: heuristic.total,
                    ),
                    style: text.titleMedium?.copyWith(color: levelColor),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(tr.disclaimer,
                style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant)),
            const SizedBox(height: 12),
            for (final bar in heuristic.bars)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Expanded(
                          child: Text(barLabel(bar, heuristic),
                              style: text.bodySmall),
                        ),
                        const SizedBox(width: 8),
                        Text('${bar.score} / ${bar.max}',
                            style: text.labelMedium
                                ?.copyWith(fontWeight: FontWeight.w700)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    LinearProgressIndicator(
                      value: bar.max == 0 ? 0 : bar.score / bar.max,
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(4),
                      color: CycleFormat.hex(bar.colorHex),
                      backgroundColor: scheme.surfaceContainerHighest,
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

Color _severityColor(RiskSeverity severity) {
  switch (severity) {
    case RiskSeverity.critical:
      return const Color(0xFFEF4444);
    case RiskSeverity.high:
      return const Color(0xFFF97316);
    case RiskSeverity.medium:
      return const Color(0xFFF59E0B);
    case RiskSeverity.low:
      return const Color(0xFF10B981);
  }
}

class _FlagsCard extends StatelessWidget {
  const _FlagsCard({required this.heuristic});

  final HeuristicResult heuristic;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(t.cyclePlanner.risk.alertsTitle, style: text.titleMedium),
            const SizedBox(height: 12),
            for (final flag in heuristic.flags)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _FlagTile(
                  color: _severityColor(flag.severity),
                  badge: severityLabel(flag.severity),
                  title: flagText(flag, heuristic).title,
                  desc: flagText(flag, heuristic).desc,
                  descColor: scheme.onSurfaceVariant,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _FlagTile extends StatelessWidget {
  const _FlagTile({
    required this.color,
    required this.badge,
    required this.title,
    required this.desc,
    required this.descColor,
  });

  final Color color;
  final String badge;
  final String title;
  final String desc;
  final Color descColor;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Container(
        color: color.withValues(alpha: 0.10),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Container(width: 4, color: color),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(badge,
                          style: text.labelSmall?.copyWith(
                              color: color, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 2),
                      Text(title,
                          style: text.bodyMedium
                              ?.copyWith(fontWeight: FontWeight.w700)),
                      const SizedBox(height: 4),
                      Text(desc,
                          style: text.bodySmall?.copyWith(color: descColor)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RunsCard extends StatelessWidget {
  const _RunsCard({required this.result});

  final SimulationResult result;

  @override
  Widget build(BuildContext context) {
    final tr = t.cyclePlanner.runs;
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    Widget kv(String k, String v) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: Text(k,
                    style: text.bodySmall
                        ?.copyWith(color: scheme.onSurfaceVariant)),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(v,
                    textAlign: TextAlign.end,
                    style: text.bodySmall?.copyWith(fontWeight: FontWeight.w600)),
              ),
            ],
          ),
        );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(tr.title, style: text.titleMedium),
            const SizedBox(height: 12),
            for (final run in result.compounds)
              Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: CycleFormat.hex(run.colorHex),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(run.substance.name,
                              style: text.titleSmall),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    kv(
                      t.cyclePlanner.compounds.frequency,
                      frequencyLabel(run.frequency),
                    ),
                    kv(
                      tr.period,
                      tr.periodValue(start: run.startWeek, end: run.endWeek),
                    ),
                    kv(
                      tr.weeklyDose,
                      '${CycleFormat.number(run.weeklyDose)} mg',
                    ),
                    kv(
                      tr.totalDose,
                      '${CycleFormat.number(run.totalCycleDose, decimals: 1)} mg',
                    ),
                    kv(tr.applications, '${run.applications}'),
                    kv(
                      tr.halfLife,
                      '${CycleFormat.number(run.effectiveHalfLife)} d',
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

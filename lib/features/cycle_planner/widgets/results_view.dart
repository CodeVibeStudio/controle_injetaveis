import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:controle_injetaveis/i18n/translations.g.dart';
import 'package:controle_injetaveis/services/subscription_service.dart';
import 'package:controle_injetaveis/widgets/soft_paywall_modal.dart';

import '../controllers/cycle_planner_controller.dart';
import '../l10n/cycle_format.dart';
import '../l10n/cycle_texts.dart';
import '../models/simulation_result.dart';
import 'body_risk_map_card.dart';
import 'clinical_central_card.dart';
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
        _RiskCard(heuristic: result.heuristic),
        const SizedBox(height: 12),
        _FlagsCard(heuristic: result.heuristic),
        const SizedBox(height: 12),
        _SummaryCard(result: result),
        const SizedBox(height: 12),
        ExposureChart(result: result),
        const SizedBox(height: 12),
        ListenableBuilder(
          listenable: SubscriptionService.instance,
          builder: (context, _) {
            if (!SubscriptionService.instance.isPro) {
              return const _ProAdvancedLockedCard();
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                SerumTestosteroneCard(
                  result: result,
                  sensitivityPct: controller.sensitivityPct,
                  onSensitivityChanged: controller.setSensitivity,
                ),
                const SizedBox(height: 12),
                BodyRiskMapCard(result: result),
                const SizedBox(height: 12),
                ClinicalCentralCard(
                  result: result,
                  clinicalCentral: controller.catalog.clinicalCentral,
                ),
              ],
            );
          },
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
            Text(
              t.cyclePlanner.emptyResult.title,
              style: text.titleMedium,
              textAlign: TextAlign.center,
            ),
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
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: scheme.onTertiaryContainer),
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryCopy {
  const _SummaryCopy({
    required this.detectionTitle,
    required this.empirical,
    required this.days,
    required this.scoreBadgePrefix,
  });

  final String detectionTitle;
  final String empirical;
  final String days;
  final String scoreBadgePrefix;

  static _SummaryCopy current() {
    switch (LocaleSettings.currentLocale.languageCode) {
      case 'en':
        return const _SummaryCopy(
          detectionTitle: 'Estimated Detection Window',
          empirical: 'Empirical',
          days: 'days',
          scoreBadgePrefix: 'Score',
        );
      case 'es':
        return const _SummaryCopy(
          detectionTitle: 'Ventana Estimada de Detección',
          empirical: 'Empírica',
          days: 'días',
          scoreBadgePrefix: 'Score',
        );
      default:
        return const _SummaryCopy(
          detectionTitle: 'Janela Estimada de Detecção',
          empirical: 'Empírica',
          days: 'dias',
          scoreBadgePrefix: 'Score',
        );
    }
  }
}

class _SummaryKpiTile extends StatelessWidget {
  const _SummaryKpiTile({
    required this.label,
    required this.value,
    this.valueColor,
  });

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: const Color(0xFF0B1220),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF1E293B)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Text(
            label,
            style: text.labelSmall?.copyWith(
              color: const Color(0xFF94A3B8),
              fontSize: 10.5,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: text.bodyMedium?.copyWith(
              fontWeight: FontWeight.w800,
              color: valueColor ?? const Color(0xFFE2E8F0),
              height: 1.25,
            ),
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
    final copy = _SummaryCopy.current();
    final c = result.config;
    final s = result.summary;

    final halfLifeValue = s.longestHalfLifeName == null
        ? '—'
        : (s.longestHalfLifeScExtended
              ? tr.longestHalfLifeScValue(
                  name: s.longestHalfLifeName!,
                  days: CycleFormat.number(s.longestHalfLifeDays),
                )
              : tr.longestHalfLifeValue(
                  name: s.longestHalfLifeName!,
                  days: CycleFormat.number(s.longestHalfLifeDays),
                ));

    final tiles = <Widget>[
      _SummaryKpiTile(
        label: tr.profileRoute,
        value: tr.profileRouteValue(
          sex: sexLabel(c.sex),
          weight: CycleFormat.number(c.weightKg, decimals: 1),
          route: routeLabel(c.route),
        ),
      ),
      _SummaryKpiTile(
        label: tr.period,
        value: tr.periodValue(
          start: CycleFormat.date(c.startDate),
          end: CycleFormat.date(c.endDate),
        ),
      ),
      _SummaryKpiTile(
        label: tr.peakWeeklyDose,
        value: tr.peakWeeklyDoseValue(
          mg: CycleFormat.number(s.peakWeeklyDose),
          perKg: CycleFormat.number(s.weeklyDosePerKg),
        ),
        valueColor: const Color(0xFF38BDF8),
      ),
      _SummaryKpiTile(
        label: tr.oscillation,
        value: tr.oscillationValue(pct: s.cycleOscillationPct),
      ),
      _SummaryKpiTile(
        label: tr.totalApplications,
        value: tr.totalApplicationsValue(
          injections: s.totalInjections,
          orals: s.totalOralDoses,
          total: s.totalApplications,
        ),
      ),
      _SummaryKpiTile(label: tr.longestHalfLife, value: halfLifeValue),
      _SummaryKpiTile(
        label: tr.tpcStart,
        value: tpcDateLabel(s, c.sex),
        valueColor: const Color(0xFF2DD4BF),
      ),
      _SummaryKpiTile(
        label: tr.indexes,
        value: tr.indexesValue(
          suppression: CycleFormat.number(s.suppressionIndex),
          liver: CycleFormat.number(s.liverStress),
        ),
      ),
    ];

    final detectionRuns = result.compounds
        .where(
          (r) =>
              r.substance.detectionEmpiricalDays > 0 || r.pkDetectionDays > 0,
        )
        .toList(growable: false);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    tr.title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0B1220),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFF1E293B)),
                  ),
                  child: Text(
                    tr.peakExposureValue(
                      mg: CycleFormat.number(s.peakTotalMg, decimals: 1),
                    ),
                    style: const TextStyle(
                      color: Color(0xFF38BDF8),
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            LayoutBuilder(
              builder: (context, constraints) {
                final cols = constraints.maxWidth >= 620 ? 4 : 2;
                final rows = <Widget>[];
                for (var i = 0; i < tiles.length; i += cols) {
                  final slice = tiles.sublist(
                    i,
                    math.min(i + cols, tiles.length),
                  );
                  rows.add(
                    IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          for (var j = 0; j < slice.length; j++) ...<Widget>[
                            if (j > 0) const SizedBox(width: 8),
                            Expanded(child: slice[j]),
                          ],
                          for (var j = slice.length; j < cols; j++) ...<Widget>[
                            const SizedBox(width: 8),
                            const Expanded(child: SizedBox.shrink()),
                          ],
                        ],
                      ),
                    ),
                  );
                  if (i + cols < tiles.length) {
                    rows.add(const SizedBox(height: 8));
                  }
                }
                return Column(children: rows);
              },
            ),
            if (detectionRuns.isNotEmpty) ...<Widget>[
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF0B1220),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFF1E293B)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        const Icon(
                          Icons.biotech_outlined,
                          size: 16,
                          color: Color(0xFF38BDF8),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          copy.detectionTitle,
                          style: const TextStyle(
                            color: Color(0xFF38BDF8),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    for (final run in detectionRuns)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text.rich(
                          TextSpan(
                            style: const TextStyle(
                              color: Color(0xFFCBD5E1),
                              fontSize: 11.5,
                              height: 1.35,
                            ),
                            children: <TextSpan>[
                              TextSpan(
                                text: '${run.substance.shortName}: ',
                                style: const TextStyle(
                                  color: Color(0xFFE2E8F0),
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              TextSpan(
                                text: <String>[
                                  if (run
                                      .substance
                                      .detectionMetaboliteNote
                                      .isNotEmpty)
                                    run.substance.detectionMetaboliteNote,
                                  if (run.substance.detectionEmpiricalDays > 0)
                                    '~${run.substance.detectionEmpiricalDays} ${copy.days} (${copy.empirical})',
                                  if (run.pkDetectionDays > 0)
                                    '~${run.pkDetectionDays} ${copy.days} (PK)',
                                ].join(', '),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ScoreGaugePainter extends CustomPainter {
  const _ScoreGaugePainter({required this.score, required this.color});

  final int score;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.shortestSide - 10) / 2;

    canvas.drawCircle(
      center,
      radius - 2,
      Paint()..color = color.withValues(alpha: 0.14),
    );

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = const Color(0xFF1E293B)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6,
    );

    final sweep = (score.clamp(0, 100) / 100.0) * (2 * math.pi);
    final arcPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      sweep,
      false,
      arcPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _ScoreGaugePainter oldDelegate) =>
      oldDelegate.score != score || oldDelegate.color != color;
}

class _RiskCard extends StatelessWidget {
  const _RiskCard({required this.heuristic});

  final HeuristicResult heuristic;

  @override
  Widget build(BuildContext context) {
    final tr = t.cyclePlanner.risk;
    final copy = _SummaryCopy.current();
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final levelColor = CycleFormat.hex(heuristic.colorHex);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                SizedBox(
                  width: 72,
                  height: 72,
                  child: CustomPaint(
                    painter: _ScoreGaugePainter(
                      score: heuristic.total,
                      color: levelColor,
                    ),
                    child: Center(
                      child: Text(
                        '${heuristic.total}',
                        style: text.headlineSmall?.copyWith(
                          color: levelColor,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: <Widget>[
                          Text(
                            riskLevelLabel(heuristic.level),
                            style: text.titleMedium?.copyWith(
                              color: levelColor,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: levelColor.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: levelColor.withValues(alpha: 0.45),
                              ),
                            ),
                            child: Text(
                              '${copy.scoreBadgePrefix} ${heuristic.total} / 100',
                              style: TextStyle(
                                color: levelColor,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        tr.disclaimer,
                        style: text.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            for (final bar in heuristic.bars)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Expanded(
                          child: Text(
                            barLabel(bar, heuristic),
                            style: text.bodySmall,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '${bar.score} / ${bar.max}',
                          style: text.labelMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    LinearProgressIndicator(
                      value: bar.max == 0 ? 0 : bar.score / bar.max,
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(4),
                      color: CycleFormat.hex(bar.colorHex),
                      backgroundColor: const Color(0xFF1E293B),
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
                      Text(
                        badge,
                        style: text.labelSmall?.copyWith(
                          color: color,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        title,
                        style: text.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        desc,
                        style: text.bodySmall?.copyWith(color: descColor),
                      ),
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
            child: Text(
              k,
              style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              v,
              textAlign: TextAlign.end,
              style: text.bodySmall?.copyWith(fontWeight: FontWeight.w600),
            ),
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
                          child: Text(
                            run.substance.name,
                            style: text.titleSmall,
                          ),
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

class _ProAdvancedLockedCard extends StatelessWidget {
  const _ProAdvancedLockedCard();

  @override
  Widget build(BuildContext context) {
    final lang = LocaleSettings.currentLocale.languageCode;
    final title = lang == 'en'
        ? 'Unlock Full Clinical Analysis'
        : (lang == 'es'
              ? 'Desbloquea el Análisis Clínico Completo'
              : 'Desbloqueie a Análise Clínica Completa');
    final subtitle = lang == 'en'
        ? 'Available on the PRO plan:'
        : (lang == 'es'
              ? 'Disponible en el plan PRO:'
              : 'Disponível no plano PRO:');
    final items = lang == 'en'
        ? const <String>[
            'Estimated Serum Testosterone (LC-MS/MS vs ECLIA) & sensitivity slider',
            'Interactive Heuristic Body Risk Map',
            'Protocol Clinical Hub (5 tabs: sheets, labs, injection, PCT & risks)',
            'Save and reload plans in the cloud',
          ]
        : (lang == 'es'
              ? const <String>[
                  'Testosterona Sérica Estimada (LC-MS/MS vs ECLIA) y ajuste de sensibilidad',
                  'Mapa Corporal de Riesgo interactivo',
                  'Central Clínica del Protocolo (5 pestañas: fichas, exámenes, aplicación, TPC y riesgos)',
                  'Guardar y cargar planes en la nube',
                ]
              : const <String>[
                  'Estimativa de Testosterona Sérica (LC-MS/MS vs ECLIA) com ajuste de sensibilidade',
                  'Mapa Corporal de Risco interativo',
                  'Central Clínica do Protocolo (5 abas: fichas, exames, aplicações, TPC e riscos)',
                  'Salvar e carregar planejamentos na nuvem',
                ]);
    final cta = lang == 'en'
        ? 'Unlock with PRO'
        : (lang == 'es' ? 'Desbloquear con PRO' : 'Desbloquear no PRO');

    return Card(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF0B1220),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: const Color(0xFFF59E0B).withValues(alpha: 0.45),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF59E0B).withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.workspace_premium_rounded,
                    color: Color(0xFFFBBF24),
                    size: 22,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        title,
                        style: const TextStyle(
                          color: Color(0xFFE2E8F0),
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          color: Color(0xFF94A3B8),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            for (final line in items)
              Padding(
                padding: const EdgeInsets.only(bottom: 5),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const Icon(
                      Icons.lock_outline_rounded,
                      size: 14,
                      color: Color(0xFFFBBF24),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        line,
                        style: const TextStyle(
                          color: Color(0xFFCBD5E1),
                          fontSize: 12.2,
                          height: 1.32,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFFF59E0B),
                  foregroundColor: const Color(0xFF0B1220),
                ),
                onPressed: () {
                  showSoftPaywallModal(
                    context,
                    title: t.pro.features.simulator,
                    description: t.pro.subtitle,
                    icon: Icons.workspace_premium_rounded,
                  );
                },
                icon: const Icon(Icons.lock_open_rounded),
                label: Text(
                  cta,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

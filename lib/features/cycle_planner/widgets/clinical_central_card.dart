import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:controle_injetaveis/i18n/translations.g.dart';

import '../l10n/cycle_format.dart';
import '../l10n/cycle_texts.dart';
import '../models/catalog.dart';
import '../models/cycle_plan.dart';
import '../models/simulation_result.dart';

class ClinicalCentralCard extends StatefulWidget {
  const ClinicalCentralCard({
    super.key,
    required this.result,
    this.clinicalCentral,
  });

  final SimulationResult result;
  final ClinicalCentral? clinicalCentral;

  @override
  State<ClinicalCentralCard> createState() => _ClinicalCentralCardState();
}

class _ClinicalCentralCardState extends State<ClinicalCentralCard> {
  int _tabIndex = 0;

  static const Color _boxBg = Color(0xFF0B1220);
  static const Color _boxBorder = Color(0xFF1E293B);
  static const Color _textMain = Color(0xFFE2E8F0);
  static const Color _textSub = Color(0xFFCBD5E1);
  static const Color _textMuted = Color(0xFF94A3B8);

  Color _safeHex(String raw, Color fallback) {
    try {
      if (raw.replaceFirst('#', '').length == 6) {
        return CycleFormat.hex(raw);
      }
    } catch (_) {}
    return fallback;
  }

  @override
  Widget build(BuildContext context) {
    final copy = _CentralCopy.current();
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final isFemale = widget.result.config.sex == Sex.female;
    final route = widget.result.config.route;
    final cc = widget.clinicalCentral;

    final tabs = <({IconData icon, String label})>[
      (icon: Icons.science_outlined, label: copy.tabSubstances),
      (icon: Icons.bloodtype_outlined, label: copy.tabExams),
      (
        icon: Icons.vaccines_outlined,
        label: '${copy.tabInjection} (${route.code})',
      ),
      (icon: Icons.healing_outlined, label: copy.tabPct),
      (icon: Icons.shield_outlined, label: copy.tabRisks),
    ];

    Widget content;
    switch (_tabIndex) {
      case 0:
        content = _buildSubstancesTab(copy);
        break;
      case 1:
        content = _buildExamsTab(cc?.medicalExams, isFemale, copy);
        break;
      case 2:
        content = _buildInjectionTab(cc?.injectionGuide, route, copy);
        break;
      case 3:
        content = _buildPctTab(cc?.pctGuide, isFemale, copy);
        break;
      default:
        content = _buildRisksTab(cc?.riskMap, copy);
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(copy.title, style: text.titleMedium),
            const SizedBox(height: 4),
            Text(
              copy.subtitle(sexLabel(widget.result.config.sex), routeLabel(route)),
              style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: 12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: <Widget>[
                  for (var i = 0; i < tabs.length; i++)
                    Padding(
                      padding: EdgeInsets.only(right: i == tabs.length - 1 ? 0 : 8),
                      child: ChoiceChip(
                        showCheckmark: false,
                        avatar: Icon(
                          tabs[i].icon,
                          size: 16,
                          color: _tabIndex == i
                              ? scheme.onPrimaryContainer
                              : scheme.onSurfaceVariant,
                        ),
                        label: Text(tabs[i].label),
                        selected: _tabIndex == i,
                        onSelected: (_) => setState(() => _tabIndex = i),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            content,
          ],
        ),
      ),
    );
  }

  Widget _buildMissing() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _boxBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _boxBorder),
      ),
      child: Text(
        _CentralCopy.current().unavailable,
        style: const TextStyle(color: _textMuted, fontSize: 12.5),
      ),
    );
  }

  Widget _buildSubstancesTab(_CentralCopy copy) {
    final runs = widget.result.compounds;
    return LayoutBuilder(
      builder: (context, constraints) {
        final cols = constraints.maxWidth >= 680 ? 2 : 1;
        final rows = <Widget>[];
        for (var i = 0; i < runs.length; i += cols) {
          final slice = runs.sublist(i, math.min(i + cols, runs.length));
          rows.add(
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  for (var j = 0; j < slice.length; j++) ...<Widget>[
                    if (j > 0) const SizedBox(width: 10),
                    Expanded(
                      child: _SubstanceSheetCard(run: slice[j], copy: copy),
                    ),
                  ],
                  for (var j = slice.length; j < cols; j++) ...<Widget>[
                    const SizedBox(width: 10),
                    const Expanded(child: SizedBox.shrink()),
                  ],
                ],
              ),
            ),
          );
          if (i + cols < runs.length) rows.add(const SizedBox(height: 10));
        }
        return Column(children: rows);
      },
    );
  }

  Widget _buildExamsTab(
    MedicalExamsData? data,
    bool isFemale,
    _CentralCopy copy,
  ) {
    final cycleExams = widget.result.summary.exams;
    if (data == null && cycleExams.isEmpty) return _buildMissing();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        if (cycleExams.isNotEmpty) ...<Widget>[
          _SectionContainer(
            title: copy.priorityExamsTitle,
            icon: Icons.check_circle_outline_rounded,
            accent: const Color(0xFF38BDF8),
            child: Wrap(
              spacing: 6,
              runSpacing: 6,
              children: <Widget>[
                for (final exam in cycleExams)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: const Color(0xFF38BDF8).withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: const Color(0xFF38BDF8).withValues(alpha: 0.4),
                      ),
                    ),
                    child: Text(
                      exam,
                      style: const TextStyle(
                        color: _textMain,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 10),
        ],
        if (data != null && data.cronograma.isNotEmpty) ...<Widget>[
          _SectionContainer(
            title: copy.examsTimelineTitle,
            icon: Icons.calendar_month_outlined,
            accent: const Color(0xFF2DD4BF),
            child: Column(
              children: <Widget>[
                for (final phase in data.cronograma)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Container(
                          margin: const EdgeInsets.only(top: 4),
                          width: 9,
                          height: 9,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _safeHex(phase.cor, const Color(0xFF2DD4BF)),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                phase.fase,
                                style: const TextStyle(
                                  color: _textMain,
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                phase.objetivo,
                                style: const TextStyle(
                                  color: _textMuted,
                                  fontSize: 11.5,
                                  height: 1.32,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 10),
        ],
        if (data != null)
          for (final panel in data.paineis) ...<Widget>[
            _SectionContainer(
              title: panel.categoria,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  for (final item in panel.itemsFor(isFemale))
                    _BulletLine(text: item),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
        if (data != null && data.preparoColeta.isNotEmpty)
          _SectionContainer(
            title: copy.prepTitle,
            icon: Icons.fact_check_outlined,
            accent: const Color(0xFFF59E0B),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                for (final step in data.preparoColeta) _BulletLine(text: step),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildInjectionTab(
    InjectionGuideData? data,
    InjectionRoute activeRoute,
    _CentralCopy copy,
  ) {
    if (data == null) return _buildMissing();
    final activeKey = activeRoute == InjectionRoute.im ? 'IM' : 'SC';
    final otherKey = activeRoute == InjectionRoute.im ? 'SC' : 'IM';
    final activeInfo = data.comparativoVias[activeKey];
    final otherInfo = data.comparativoVias[otherKey];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        if (activeInfo != null) ...<Widget>[
          _RouteCard(info: activeInfo, highlighted: true, badge: copy.activeRoute),
          const SizedBox(height: 10),
        ],
        if (otherInfo != null) ...<Widget>[
          _RouteCard(info: otherInfo, highlighted: false),
          const SizedBox(height: 10),
        ],
        if (data.locaisTabela.isNotEmpty) ...<Widget>[
          _SectionContainer(
            title: copy.sitesTitle,
            icon: Icons.location_on_outlined,
            accent: const Color(0xFF38BDF8),
            child: Column(
              children: <Widget>[
                for (final site in data.locaisTabela)
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F172A),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: _boxBorder),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Expanded(
                              child: Text(
                                site.local,
                                style: const TextStyle(
                                  color: _textMain,
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFF38BDF8)
                                    .withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                site.nivel,
                                style: const TextStyle(
                                  color: Color(0xFF38BDF8),
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${site.via} • ${site.agulha} • Máx.: ${site.volMax}',
                          style: const TextStyle(
                            color: Color(0xFF2DD4BF),
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          site.dica,
                          style: const TextStyle(
                            color: _textMuted,
                            fontSize: 11.2,
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 10),
        ],
        if (data.rotacao8Locais.isNotEmpty) ...<Widget>[
          _SectionContainer(
            title: copy.rotationTitle,
            icon: Icons.autorenew_rounded,
            accent: const Color(0xFF2DD4BF),
            child: Wrap(
              spacing: 6,
              runSpacing: 6,
              children: <Widget>[
                for (final spot in data.rotacao8Locais)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F172A),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: _boxBorder),
                    ),
                    child: Text(
                      spot,
                      style: const TextStyle(
                        color: _textSub,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 10),
        ],
        if (data.passoAPasso.isNotEmpty) ...<Widget>[
          _SectionContainer(
            title: copy.stepsTitle,
            icon: Icons.format_list_numbered_rounded,
            accent: const Color(0xFF38BDF8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                for (var i = 0; i < data.passoAPasso.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          '${i + 1}. ',
                          style: const TextStyle(
                            color: Color(0xFF38BDF8),
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            data.passoAPasso[i],
                            style: const TextStyle(
                              color: _textSub,
                              fontSize: 11.8,
                              height: 1.35,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 10),
        ],
        if (data.complicacoes.isNotEmpty)
          _SectionContainer(
            title: copy.complicationsTitle,
            icon: Icons.warning_amber_rounded,
            accent: const Color(0xFFF59E0B),
            child: Column(
              children: <Widget>[
                for (final c in data.complicacoes)
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: c.tipo.toUpperCase().contains('URGENTE')
                          ? const Color(0xFFEF4444).withValues(alpha: 0.12)
                          : const Color(0xFF0F172A),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: c.tipo.toUpperCase().contains('URGENTE')
                            ? const Color(0xFFEF4444).withValues(alpha: 0.5)
                            : _boxBorder,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          c.tipo,
                          style: TextStyle(
                            color: c.tipo.toUpperCase().contains('URGENTE')
                                ? const Color(0xFFF87171)
                                : const Color(0xFFFBBF24),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          c.sinal,
                          style: const TextStyle(
                            color: _textMuted,
                            fontSize: 11.2,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          c.conduta,
                          style: const TextStyle(
                            color: _textSub,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildPctTab(
    PctGuideData? data,
    bool isFemale,
    _CentralCopy copy,
  ) {
    if (data == null) return _buildMissing();
    if (isFemale) {
      final f = data.feminino;
      if (f == null) return _buildMissing();
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          _SectionContainer(
            title: copy.femalePostCycleTitle,
            icon: Icons.female_rounded,
            accent: const Color(0xFFF472B6),
            child: Text(
              f.intro,
              style: const TextStyle(color: _textSub, fontSize: 12, height: 1.4),
            ),
          ),
          const SizedBox(height: 10),
          if (f.problemasExclusivos.isNotEmpty) ...<Widget>[
            _SectionContainer(
              title: copy.femaleIssuesTitle,
              child: Column(
                children: <Widget>[
                  for (final issue in f.problemasExclusivos)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            issue.titulo,
                            style: const TextStyle(
                              color: Color(0xFFFBBF24),
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            issue.desc,
                            style: const TextStyle(
                              color: _textSub,
                              fontSize: 11.5,
                              height: 1.32,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
          if (f.linhaDoTempo.isNotEmpty) ...<Widget>[
            _SectionContainer(
              title: copy.timelineTitle,
              icon: Icons.timeline_rounded,
              accent: const Color(0xFF38BDF8),
              child: Column(
                children: <Widget>[
                  for (final step in f.linhaDoTempo)
                    Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0F172A),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: _boxBorder),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            step.sem,
                            style: const TextStyle(
                              color: Color(0xFF38BDF8),
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            step.evento,
                            style: const TextStyle(
                              color: _textMain,
                              fontSize: 11.5,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            step.acao,
                            style: const TextStyle(
                              color: _textMuted,
                              fontSize: 11.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
          if (f.podeFazer.isNotEmpty) ...<Widget>[
            _SectionContainer(
              title: copy.allowedTitle,
              icon: Icons.check_circle_outline_rounded,
              accent: const Color(0xFF10B981),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  for (final line in f.podeFazer) _BulletLine(text: line),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
          if (f.nuncaFazer.isNotEmpty) ...<Widget>[
            _SectionContainer(
              title: copy.neverDoTitle,
              icon: Icons.block_rounded,
              accent: const Color(0xFFEF4444),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  for (final line in f.nuncaFazer) _BulletLine(text: line),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
          if (f.suplementosNaturais.isNotEmpty)
            _SupplementsSection(
              title: copy.supplementsTitle,
              items: f.suplementosNaturais,
            ),
        ],
      );
    }

    final m = data.masculino;
    if (m == null) return _buildMissing();

    String activeKey;
    switch (widget.result.summary.tpcType) {
      case TpcType.oral:
        activeKey = 'oral';
        break;
      case TpcType.shortInjectable:
        activeKey = 'curto';
        break;
      case TpcType.longInjectable:
        activeKey = 'longo';
        break;
      case TpcType.none:
        activeKey = 'sem_supressao';
        break;
    }

    final activeProtocol = m.protocolos[activeKey];
    final otherEntries =
        m.protocolos.entries.where((e) => e.key != activeKey).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _SectionContainer(
          title: copy.malePctTitle,
          icon: Icons.male_rounded,
          accent: const Color(0xFF2DD4BF),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                m.intro,
                style:
                    const TextStyle(color: _textSub, fontSize: 12, height: 1.4),
              ),
              const SizedBox(height: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF2DD4BF).withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: const Color(0xFF2DD4BF).withValues(alpha: 0.4),
                  ),
                ),
                child: Text(
                  '${copy.estimatedStart}: ${tpcDateLabel(widget.result.summary, widget.result.config.sex)}',
                  style: const TextStyle(
                    color: Color(0xFF2DD4BF),
                    fontSize: 11.8,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        if (activeProtocol != null) ...<Widget>[
          _PctProtocolCard(
            protocol: activeProtocol,
            highlighted: true,
            badge: copy.suggestedForCycle,
            copy: copy,
          ),
          const SizedBox(height: 10),
        ],
        if (otherEntries.isNotEmpty) ...<Widget>[
          Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: Container(
              decoration: BoxDecoration(
                color: _boxBg,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: _boxBorder),
              ),
              child: ExpansionTile(
                shape: const Border(),
                collapsedShape: const Border(),
                iconColor: const Color(0xFF38BDF8),
                collapsedIconColor: _textMuted,
                title: Text(
                  copy.otherProtocols,
                  style: const TextStyle(
                    color: _textMain,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                children: <Widget>[
                  for (final entry in otherEntries) ...<Widget>[
                    _PctProtocolCard(
                      protocol: entry.value,
                      highlighted: false,
                      copy: copy,
                    ),
                    if (entry != otherEntries.last) const SizedBox(height: 8),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
        if (m.suplementosNaturais.isNotEmpty) ...<Widget>[
          _SupplementsSection(
            title: copy.supplementsTitle,
            items: m.suplementosNaturais,
          ),
          const SizedBox(height: 10),
        ],
        if (m.sinaisRecuperacao.isNotEmpty)
          _SectionContainer(
            title: copy.recoverySignsTitle,
            icon: Icons.verified_outlined,
            accent: const Color(0xFF10B981),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                for (final sign in m.sinaisRecuperacao) _BulletLine(text: sign),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildRisksTab(RiskMapData? data, _CentralCopy copy) {
    if (data == null) return _buildMissing();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        if (data.sistemas.isNotEmpty) ...<Widget>[
          _SectionContainer(
            title: copy.riskSystemsTitle,
            icon: Icons.monitor_heart_outlined,
            accent: const Color(0xFFF59E0B),
            child: Column(
              children: <Widget>[
                for (final s in data.sistemas)
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F172A),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: _boxBorder),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          '${s.icone} ${s.sistema}',
                          style: const TextStyle(
                            color: _textMain,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          s.risco,
                          style: const TextStyle(
                            color: _textSub,
                            fontSize: 11.4,
                            height: 1.32,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          '${copy.actionPrefix}: ${s.acao}',
                          style: const TextStyle(
                            color: Color(0xFF2DD4BF),
                            fontSize: 11.2,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 10),
        ],
        if (data.naoMisturar.isNotEmpty) ...<Widget>[
          _SectionContainer(
            title: copy.avoidCombosTitle,
            icon: Icons.dangerous_outlined,
            accent: const Color(0xFFEF4444),
            child: Column(
              children: <Widget>[
                for (final item in data.naoMisturar)
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEF4444).withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: const Color(0xFFEF4444).withValues(alpha: 0.4),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          item.combo,
                          style: const TextStyle(
                            color: Color(0xFFF87171),
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          item.motivo,
                          style: const TextStyle(
                            color: _textSub,
                            fontSize: 11.4,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 10),
        ],
        if (data.redFlagsUrgentes.isNotEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFEF4444).withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: const Color(0xFFEF4444).withValues(alpha: 0.6),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    const Icon(
                      Icons.emergency_outlined,
                      size: 18,
                      color: Color(0xFFF87171),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        copy.redFlagsTitle,
                        style: const TextStyle(
                          color: Color(0xFFF87171),
                          fontSize: 12.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                for (final rf in data.redFlagsUrgentes)
                  _BulletLine(text: rf, bulletColor: const Color(0xFFF87171)),
              ],
            ),
          ),
      ],
    );
  }
}

class _SubstanceSheetCard extends StatelessWidget {
  const _SubstanceSheetCard({required this.run, required this.copy});

  final CompoundRun run;
  final _CentralCopy copy;

  @override
  Widget build(BuildContext context) {
    final c = run.substance;
    final p = c.clinicalProfile;

    Widget kv(String k, String v, {Color? color}) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              k,
              style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 10.5),
            ),
            const SizedBox(height: 1),
            Text(
              v,
              style: TextStyle(
                color: color ?? const Color(0xFFE2E8F0),
                fontSize: 11.8,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        );

    final isFemaleForbidden =
        (p?.indicacaoMulher.toLowerCase() ?? '') == 'proibida';

    return Container(
      padding: const EdgeInsets.all(14),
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
                      c.name,
                      style: const TextStyle(
                        color: Color(0xFFE2E8F0),
                        fontSize: 13.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${p?.classe.isNotEmpty == true ? p!.classe : c.category} • ${run.effectiveRoute} • A:A ${c.anabolicAndrogenic}',
                      style: const TextStyle(
                        color: Color(0xFF94A3B8),
                        fontSize: 10.8,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFF38BDF8).withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: const Color(0xFF38BDF8).withValues(alpha: 0.4),
                  ),
                ),
                child: Text(
                  '${copy.weeksShort} ${run.startWeek}–${run.endWeek}',
                  style: const TextStyle(
                    color: Color(0xFF38BDF8),
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          if (p != null && p.mecanismo.isNotEmpty) ...<Widget>[
            const SizedBox(height: 8),
            Text(
              p.mecanismo,
              style: const TextStyle(
                color: Color(0xFFCBD5E1),
                fontSize: 11.5,
                height: 1.35,
              ),
            ),
          ],
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFF0F172A),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFF1E293B)),
            ),
            child: Column(
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: kv(
                        copy.dosePerApp,
                        '${CycleFormat.number(run.doseMg)} mg',
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: kv(
                        copy.frequency,
                        frequencyLabel(run.frequency),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: kv(
                        copy.weeklyDose,
                        '${CycleFormat.number(run.weeklyDose)} mg/sem',
                        color: const Color(0xFF38BDF8),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: kv(
                        copy.halfLife,
                        '${CycleFormat.number(run.effectiveHalfLife)} d',
                      ),
                    ),
                  ],
                ),
                if (p != null) ...<Widget>[
                  const SizedBox(height: 8),
                  Row(
                    children: <Widget>[
                      Expanded(child: kv(copy.aromatization, p.aromatizacao)),
                      const SizedBox(width: 8),
                      Expanded(child: kv(copy.retention, p.retencao)),
                    ],
                  ),
                ],
              ],
            ),
          ),
          if (p != null) ...<Widget>[
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFF0F172A),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFF1E293B)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    '${copy.refMale}: ${p.doseHomem}',
                    style: const TextStyle(
                      color: Color(0xFFE2E8F0),
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '${copy.refFemale}: ${p.doseMulher} (${copy.virilization}: ${p.virilizacao})',
                    style: TextStyle(
                      color: isFemaleForbidden
                          ? const Color(0xFFF87171)
                          : const Color(0xFFCBD5E1),
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (p != null && p.beneficios.isNotEmpty) ...<Widget>[
            const SizedBox(height: 10),
            Text(
              copy.benefitsTitle,
              style: const TextStyle(
                color: Color(0xFF34D399),
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            for (final b in p.beneficios)
              _BulletLine(text: b, bulletColor: const Color(0xFF34D399)),
          ],
          if (c.sideEffects.isNotEmpty) ...<Widget>[
            const SizedBox(height: 8),
            Text(
              copy.sideEffectsTitle,
              style: const TextStyle(
                color: Color(0xFFFBBF24),
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            for (final s in c.sideEffects)
              _BulletLine(text: s, bulletColor: const Color(0xFFFBBF24)),
          ],
          if (p != null && p.combinacoesEvitar.isNotEmpty) ...<Widget>[
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: const Color(0xFFF59E0B).withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: const Color(0xFFF59E0B).withValues(alpha: 0.4),
                ),
              ),
              child: Text(
                '${copy.clinicalNote}: ${p.combinacoesEvitar}',
                style: const TextStyle(
                  color: Color(0xFFFDE68A),
                  fontSize: 11,
                  height: 1.32,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _RouteCard extends StatelessWidget {
  const _RouteCard({
    required this.info,
    required this.highlighted,
    this.badge,
  });

  final RouteComparison info;
  final bool highlighted;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    final accent =
        highlighted ? const Color(0xFF2DD4BF) : const Color(0xFF64748B);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: highlighted
            ? const Color(0xFF2DD4BF).withValues(alpha: 0.08)
            : const Color(0xFF0B1220),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: highlighted
              ? const Color(0xFF2DD4BF).withValues(alpha: 0.55)
              : const Color(0xFF1E293B),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  info.titulo,
                  style: TextStyle(
                    color: highlighted ? accent : const Color(0xFFE2E8F0),
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              if (badge != null)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    badge!,
                    style: TextStyle(
                      color: accent,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          _BulletLine(text: 'Profundidade: ${info.profundidade}'),
          _BulletLine(text: 'Agulhas: ${info.agulhas}'),
          _BulletLine(text: 'Seringa: ${info.seringa}'),
          _BulletLine(text: 'Cinética: ${info.farmacocinetica}'),
          _BulletLine(text: 'Técnica: ${info.pele}'),
          const SizedBox(height: 4),
          Text(
            info.alerta,
            style: const TextStyle(
              color: Color(0xFFFDE68A),
              fontSize: 11.2,
              height: 1.32,
            ),
          ),
        ],
      ),
    );
  }
}

class _PctProtocolCard extends StatelessWidget {
  const _PctProtocolCard({
    required this.protocol,
    required this.highlighted,
    required this.copy,
    this.badge,
  });

  final PctProtocol protocol;
  final bool highlighted;
  final _CentralCopy copy;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    final accent =
        highlighted ? const Color(0xFF38BDF8) : const Color(0xFF64748B);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: highlighted
            ? const Color(0xFF38BDF8).withValues(alpha: 0.08)
            : const Color(0xFF0F172A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: highlighted
              ? const Color(0xFF38BDF8).withValues(alpha: 0.5)
              : const Color(0xFF1E293B),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          if (badge != null) ...<Widget>[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                badge!,
                style: TextStyle(
                  color: accent,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: 6),
          ],
          Text(
            protocol.titulo,
            style: const TextStyle(
              color: Color(0xFFE2E8F0),
              fontSize: 12.8,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          _BulletLine(text: '${copy.waitLabel}: ${protocol.espera}'),
          _BulletLine(text: '${copy.durationLabel}: ${protocol.duracao}'),
          _BulletLine(text: 'HCG: ${protocol.hcg}'),
          if (protocol.passos.isNotEmpty) ...<Widget>[
            const SizedBox(height: 4),
            for (final step in protocol.passos)
              _BulletLine(text: step, bulletColor: accent),
          ],
        ],
      ),
    );
  }
}

class _SupplementsSection extends StatelessWidget {
  const _SupplementsSection({required this.title, required this.items});

  final String title;
  final List<SupplementInfo> items;

  @override
  Widget build(BuildContext context) {
    return _SectionContainer(
      title: title,
      icon: Icons.eco_outlined,
      accent: const Color(0xFF10B981),
      child: Column(
        children: <Widget>[
          for (final item in items)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 7),
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: const Color(0xFF0F172A),
                borderRadius: BorderRadius.circular(9),
                border: Border.all(color: const Color(0xFF1E293B)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          item.nome,
                          style: const TextStyle(
                            color: Color(0xFFE2E8F0),
                            fontSize: 11.8,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        item.dose,
                        style: const TextStyle(
                          color: Color(0xFF34D399),
                          fontSize: 10.8,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.foco,
                    style: const TextStyle(
                      color: Color(0xFF94A3B8),
                      fontSize: 11,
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

class _SectionContainer extends StatelessWidget {
  const _SectionContainer({
    required this.title,
    required this.child,
    this.icon,
    this.accent,
  });

  final String title;
  final Widget child;
  final IconData? icon;
  final Color? accent;

  @override
  Widget build(BuildContext context) {
    final c = accent ?? const Color(0xFF38BDF8);
    return Container(
      width: double.infinity,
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
            children: <Widget>[
              if (icon != null) ...<Widget>[
                Icon(icon, size: 16, color: c),
                const SizedBox(width: 7),
              ],
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    color: c,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}

class _BulletLine extends StatelessWidget {
  const _BulletLine({required this.text, this.bulletColor});

  final String text;
  final Color? bulletColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            '• ',
            style: TextStyle(
              color: bulletColor ?? const Color(0xFF94A3B8),
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Color(0xFFCBD5E1),
                fontSize: 11.5,
                height: 1.32,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CentralCopy {
  const _CentralCopy({
    required this.title,
    required this.subtitle,
    required this.tabSubstances,
    required this.tabExams,
    required this.tabInjection,
    required this.tabPct,
    required this.tabRisks,
    required this.unavailable,
    required this.weeksShort,
    required this.dosePerApp,
    required this.frequency,
    required this.weeklyDose,
    required this.halfLife,
    required this.aromatization,
    required this.retention,
    required this.refMale,
    required this.refFemale,
    required this.virilization,
    required this.benefitsTitle,
    required this.sideEffectsTitle,
    required this.clinicalNote,
    required this.priorityExamsTitle,
    required this.examsTimelineTitle,
    required this.prepTitle,
    required this.activeRoute,
    required this.sitesTitle,
    required this.rotationTitle,
    required this.stepsTitle,
    required this.complicationsTitle,
    required this.malePctTitle,
    required this.femalePostCycleTitle,
    required this.femaleIssuesTitle,
    required this.timelineTitle,
    required this.allowedTitle,
    required this.neverDoTitle,
    required this.estimatedStart,
    required this.suggestedForCycle,
    required this.otherProtocols,
    required this.waitLabel,
    required this.durationLabel,
    required this.supplementsTitle,
    required this.recoverySignsTitle,
    required this.riskSystemsTitle,
    required this.actionPrefix,
    required this.avoidCombosTitle,
    required this.redFlagsTitle,
  });

  final String title;
  final String Function(String sex, String route) subtitle;
  final String tabSubstances;
  final String tabExams;
  final String tabInjection;
  final String tabPct;
  final String tabRisks;
  final String unavailable;
  final String weeksShort;
  final String dosePerApp;
  final String frequency;
  final String weeklyDose;
  final String halfLife;
  final String aromatization;
  final String retention;
  final String refMale;
  final String refFemale;
  final String virilization;
  final String benefitsTitle;
  final String sideEffectsTitle;
  final String clinicalNote;
  final String priorityExamsTitle;
  final String examsTimelineTitle;
  final String prepTitle;
  final String activeRoute;
  final String sitesTitle;
  final String rotationTitle;
  final String stepsTitle;
  final String complicationsTitle;
  final String malePctTitle;
  final String femalePostCycleTitle;
  final String femaleIssuesTitle;
  final String timelineTitle;
  final String allowedTitle;
  final String neverDoTitle;
  final String estimatedStart;
  final String suggestedForCycle;
  final String otherProtocols;
  final String waitLabel;
  final String durationLabel;
  final String supplementsTitle;
  final String recoverySignsTitle;
  final String riskSystemsTitle;
  final String actionPrefix;
  final String avoidCombosTitle;
  final String redFlagsTitle;

  static _CentralCopy current() {
    switch (LocaleSettings.currentLocale.languageCode) {
      case 'en':
        return _CentralCopy(
          title: 'Protocol Clinical Hub (Reference)',
          subtitle: (sex, route) =>
              'Substance sheets, bloodwork panel, injection guide, PCT, and risk map adapted for $sex / $route. (Reference entries in PT-BR.)',
          tabSubstances: 'Substances & Sheets',
          tabExams: 'Medical Exams',
          tabInjection: 'Injection Guide',
          tabPct: 'PCT Guide',
          tabRisks: 'Risk Map',
          unavailable: 'Clinical reference data unavailable for this section.',
          weeksShort: 'Wk',
          dosePerApp: 'Dose / Application',
          frequency: 'Frequency',
          weeklyDose: 'Weekly Dose',
          halfLife: 'Effective Half-Life',
          aromatization: 'Aromatization',
          retention: 'Retention',
          refMale: 'Male ref.',
          refFemale: 'Female ref.',
          virilization: 'Virilization',
          benefitsTitle: 'Key Benefits:',
          sideEffectsTitle: 'Possible Side Effects:',
          clinicalNote: 'Clinical Note',
          priorityExamsTitle: 'Priority Exams for Your Protocol',
          examsTimelineTitle: 'Recommended Exam Schedule',
          prepTitle: 'Blood Draw Preparation',
          activeRoute: 'Active Route',
          sitesTitle: 'Injection Sites & Needles',
          rotationTitle: '8-Site Rotation Sequence',
          stepsTitle: 'Step-by-Step Technique',
          complicationsTitle: 'Possible Complications',
          malePctTitle: 'Male Post-Cycle Therapy (PCT)',
          femalePostCycleTitle: 'Female Post-Cycle (HPO Axis)',
          femaleIssuesTitle: 'Female-Specific Considerations',
          timelineTitle: 'Expected Timeline',
          allowedTitle: 'Supportive Measures',
          neverDoTitle: 'Never Do',
          estimatedStart: 'Estimated start',
          suggestedForCycle: 'Suggested for this protocol',
          otherProtocols: 'View other PCT protocols',
          waitLabel: 'Wait time',
          durationLabel: 'Duration',
          supplementsTitle: 'Supportive Supplements',
          recoverySignsTitle: 'Recovery Markers',
          riskSystemsTitle: 'Body Systems to Monitor',
          actionPrefix: 'Action',
          avoidCombosTitle: 'Combinations to Avoid',
          redFlagsTitle: 'Urgent Red Flags — Seek Immediate Care',
        );
      case 'es':
        return _CentralCopy(
          title: 'Central Clínica del Protocolo',
          subtitle: (sex, route) =>
              'Fichas de sustancias, exámenes, guía de aplicación, TPC y mapa de riesgos adaptados para $sex / $route. (Base clínica de referencia en PT-BR.)',
          tabSubstances: 'Sustancias y Fichas',
          tabExams: 'Exámenes Médicos',
          tabInjection: 'Guía de Aplicaciones',
          tabPct: 'Guía de TPC',
          tabRisks: 'Mapa de Riesgos',
          unavailable: 'Datos clínicos no disponibles para esta sección.',
          weeksShort: 'Sem',
          dosePerApp: 'Dosis / Aplicación',
          frequency: 'Frecuencia',
          weeklyDose: 'Dosis Semanal',
          halfLife: 'Vida Media Efectiva',
          aromatization: 'Aromatización',
          retention: 'Retención',
          refMale: 'Ref. Hombre',
          refFemale: 'Ref. Mujer',
          virilization: 'Virilización',
          benefitsTitle: 'Principales Beneficios:',
          sideEffectsTitle: 'Posibles Efectos Secundarios:',
          clinicalNote: 'Nota Clínica',
          priorityExamsTitle: 'Exámenes Prioritarios de tu Protocolo',
          examsTimelineTitle: 'Cronograma Recomendado',
          prepTitle: 'Preparación para Extracción',
          activeRoute: 'Vía Activa',
          sitesTitle: 'Zonas de Aplicación y Agujas',
          rotationTitle: 'Rotación de 8 Zonas',
          stepsTitle: 'Paso a Paso',
          complicationsTitle: 'Posibles Complicaciones',
          malePctTitle: 'Terapia Post-Ciclo Masculina (TPC)',
          femalePostCycleTitle: 'Post-Ciclo Femenino (Eje HPO)',
          femaleIssuesTitle: 'Consideraciones Exclusivas Femeninas',
          timelineTitle: 'Línea de Tiempo',
          allowedTitle: 'Medidas de Soporte',
          neverDoTitle: 'Nunca Hacer',
          estimatedStart: 'Inicio estimado',
          suggestedForCycle: 'Sugerido para este protocolo',
          otherProtocols: 'Ver otros protocolos de TPC',
          waitLabel: 'Espera',
          durationLabel: 'Duración',
          supplementsTitle: 'Suplementos de Soporte',
          recoverySignsTitle: 'Señales de Recuperación',
          riskSystemsTitle: 'Sistemas a Vigilar',
          actionPrefix: 'Acción',
          avoidCombosTitle: 'Combinaciones a Evitar',
          redFlagsTitle: 'Señales de Alarma — Acudir a Urgencias',
        );
      default:
        return _CentralCopy(
          title: 'Central Clínica do Protocolo (Documentação Completa)',
          subtitle: (sex, route) =>
              'Fichas das substâncias, exames médicos, guia de aplicações, TPC e mapa de riscos adaptados para $sex e via $route.',
          tabSubstances: 'Substâncias & Fichas',
          tabExams: 'Exames Médicos',
          tabInjection: 'Guia de Aplicações',
          tabPct: 'Guia de TPC',
          tabRisks: 'Mapa de Riscos',
          unavailable: 'Dados clínicos indisponíveis para esta seção.',
          weeksShort: 'Sem',
          dosePerApp: 'Dose / Aplicação',
          frequency: 'Frequência',
          weeklyDose: 'Dose Semanal',
          halfLife: 'Meia-Vida Efetiva',
          aromatization: 'Aromatização',
          retention: 'Retenção',
          refMale: 'Ref. Homem',
          refFemale: 'Ref. Mulher',
          virilization: 'Virilização',
          benefitsTitle: 'Principais Benefícios:',
          sideEffectsTitle: 'Possíveis Colaterais:',
          clinicalNote: 'Nota Clínica',
          priorityExamsTitle: 'Exames Prioritários do seu Protocolo',
          examsTimelineTitle: 'Cronograma Recomendado de Exames',
          prepTitle: 'Preparo para Coleta',
          activeRoute: 'Via Selecionada',
          sitesTitle: 'Locais de Aplicação & Agulhas',
          rotationTitle: 'Rodízio em 8 Locais',
          stepsTitle: 'Passo a Passo de Aplicação',
          complicationsTitle: 'Possíveis Complicações',
          malePctTitle: 'Terapia Pós-Ciclo Masculina (TPC)',
          femalePostCycleTitle: 'Pós-Ciclo Feminino (Eixo HPO)',
          femaleIssuesTitle: 'Pontos Exclusivos Femininos',
          timelineTitle: 'Linha do Tempo Esperada',
          allowedTitle: 'O que pode ser avaliado',
          neverDoTitle: 'Nunca Fazer',
          estimatedStart: 'Início estimado',
          suggestedForCycle: 'Sugerido para o ciclo atual',
          otherProtocols: 'Ver outros protocolos de TPC',
          waitLabel: 'Tempo de espera',
          durationLabel: 'Duração',
          supplementsTitle: 'Suplementos de Suporte',
          recoverySignsTitle: 'Sinais de Recuperação',
          riskSystemsTitle: 'Sistemas Corporais em Foco',
          actionPrefix: 'Conduta',
          avoidCombosTitle: 'Combinações a Evitar',
          redFlagsTitle: 'Sinais de Alerta Urgente — Procure Emergência',
        );
    }
  }
}

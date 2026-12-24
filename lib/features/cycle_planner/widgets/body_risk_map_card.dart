import 'package:flutter/material.dart';

import 'package:controle_injetaveis/i18n/translations.g.dart';

import '../l10n/cycle_format.dart';
import '../l10n/cycle_texts.dart';
import '../models/cycle_plan.dart';
import '../models/simulation_result.dart';

class BodyRiskMapCard extends StatefulWidget {
  const BodyRiskMapCard({super.key, required this.result});

  final SimulationResult result;

  @override
  State<BodyRiskMapCard> createState() => _BodyRiskMapCardState();
}

class _BodyRiskMapCardState extends State<BodyRiskMapCard> {
  late bool _isMale;
  String? _selectedOrganId;

  static const String _maleAsset = 'assets/cycle_planner/body_male_anatomy.png';
  static const String _femaleAsset =
      'assets/cycle_planner/body_female_anatomy.png';

  @override
  void initState() {
    super.initState();
    _isMale = widget.result.config.sex != Sex.female;
  }

  @override
  void didUpdateWidget(covariant BodyRiskMapCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.result.config.sex != widget.result.config.sex) {
      _isMale = widget.result.config.sex != Sex.female;
    }
  }

  RiskBar? _findBar(HeuristicResult h, String id) {
    for (final b in h.bars) {
      if (b.id == id) return b;
    }
    return null;
  }

  double _barRatio(RiskBar? bar) => (bar == null || bar.max == 0)
      ? 0.0
      : (bar.score / bar.max).clamp(0.0, 1.0);

  _RiskSeverity _severityFromRatio(double ratio) {
    if (ratio > 0.75) return _RiskSeverity.critical;
    if (ratio > 0.50) return _RiskSeverity.high;
    if (ratio > 0.25) return _RiskSeverity.medium;
    return _RiskSeverity.low;
  }

  List<_OrganRisk> _buildOrgans(_MapCopy copy) {
    final compounds = widget.result.compounds;
    final h = widget.result.heuristic;
    final score = h.total;

    final hasOral17aa = compounds.any((r) => r.substance.isOral17aa);
    final has19Nor = compounds.any((r) => r.substance.is19Nor);
    final hasSuppressive = compounds.any(
      (r) => r.substance.suppressionFactor > 0,
    );
    final hasAndrogenic = compounds.any(
      (r) =>
          r.substance.isTestosteroneBase ||
          r.substance.category.toLowerCase().contains('dht') ||
          r.substance.suppressionFactor > 0,
    );
    final hasGlp1 = compounds.any((r) {
      final id = r.substance.id.toLowerCase();
      return id.contains('semaglutida') ||
          id.contains('tirzepatida') ||
          id.contains('retatrutida');
    });

    final norNames = compounds
        .where((r) => r.substance.is19Nor)
        .map((r) => r.substance.shortName)
        .toSet()
        .join(', ');

    final supRatio = _barRatio(_findBar(h, 'suppression'));
    final liverRatio = _barRatio(_findBar(h, 'liver'));
    final compRatio = _barRatio(_findBar(h, 'complexity'));
    final fertRatio = _barRatio(_findBar(h, 'fertility'));

    final _RiskSeverity hptRisk = hasSuppressive
        ? _severityFromRatio(supRatio)
        : _RiskSeverity.low;
    final _RiskSeverity alopeciaRisk = !hasAndrogenic
        ? _RiskSeverity.low
        : (score >= 45 ? _RiskSeverity.medium : _RiskSeverity.low);
    final _RiskSeverity cardioRisk = _severityFromRatio(compRatio);
    final _RiskSeverity liverRisk = hasOral17aa
        ? (liverRatio > 0.5 ? _RiskSeverity.critical : _RiskSeverity.high)
        : _RiskSeverity.low;
    final _RiskSeverity giRisk = hasGlp1
        ? _RiskSeverity.medium
        : _RiskSeverity.low;
    final _RiskSeverity renalRisk = !hasSuppressive
        ? _RiskSeverity.low
        : (score >= 60 ? _RiskSeverity.high : _RiskSeverity.medium);
    final _RiskSeverity reproRisk = !hasSuppressive
        ? _RiskSeverity.low
        : (!_isMale
              ? _RiskSeverity.high
              : _severityFromRatio(has19Nor ? 0.85 : fertRatio));
    final _RiskSeverity skinRisk = !hasAndrogenic
        ? _RiskSeverity.low
        : (score >= 40 ? _RiskSeverity.medium : _RiskSeverity.low);

    return <_OrganRisk>[
      // Coluna esquerda (ordem de cima para baixo)
      _OrganRisk(
        id: 'hpt',
        number: 1,
        name: _isMale ? copy.hptMaleName : copy.hptFemaleName,
        badge: hasSuppressive
            ? '${copy.hptSuppressed} (${(_barRatio(_findBar(h, 'suppression')) * 100).round()}%)'
            : copy.noSuppression,
        pin: const Offset(0.47, 0.095),
        isLeft: true,
        risk: hptRisk,
        icon: Icons.psychology_outlined,
        impact: hasSuppressive ? copy.hptImpact : copy.hptCleanImpact,
        exams: _isMale ? copy.hptMaleExams : copy.hptFemaleExams,
        mitigation: copy.hptMitigation,
      ),
      _OrganRisk(
        id: 'hepatico',
        number: 2,
        name: copy.liverName,
        badge: hasOral17aa ? copy.liverOralBadge : copy.liverCleanBadge,
        pin: const Offset(0.445, 0.35),
        isLeft: true,
        risk: liverRisk,
        icon: Icons.medication_liquid_outlined,
        impact: hasOral17aa ? copy.liverOralImpact : copy.liverCleanImpact,
        exams: copy.liverExams,
        mitigation: hasOral17aa
            ? copy.liverOralMitigation
            : copy.liverCleanMitigation,
      ),
      _OrganRisk(
        id: 'renal',
        number: 3,
        name: copy.renalName,
        badge: hasSuppressive ? copy.renalBadge : copy.balancedBadge,
        pin: const Offset(0.38, 0.42),
        isLeft: true,
        risk: renalRisk,
        icon: Icons.water_drop_outlined,
        impact: copy.renalImpact,
        exams: copy.renalExams,
        mitigation: copy.renalMitigation,
      ),
      _OrganRisk(
        id: 'reprodutor',
        number: 4,
        name: _isMale ? copy.reproMaleName : copy.reproFemaleName,
        badge: !hasSuppressive
            ? copy.noSuppression
            : (_isMale
                  ? (has19Nor
                        ? '${copy.repro19NorBadge} ($norNames)'
                        : copy.reproMaleBadge)
                  : copy.reproFemaleBadge),
        pin: Offset(0.50, _isMale ? 0.525 : 0.505),
        isLeft: true,
        risk: reproRisk,
        icon: Icons.health_and_safety_outlined,
        impact: _isMale ? copy.reproMaleImpact : copy.reproFemaleImpact,
        exams: _isMale ? copy.reproMaleExams : copy.reproFemaleExams,
        mitigation: _isMale
            ? copy.reproMaleMitigation
            : copy.reproFemaleMitigation,
      ),
      // Coluna direita (ordem de cima para baixo)
      _OrganRisk(
        id: 'alopecia',
        number: 5,
        name: copy.scalpName,
        badge: hasAndrogenic ? copy.scalpBadge : copy.lowImpactBadge,
        pin: const Offset(0.61, 0.065),
        isLeft: false,
        risk: alopeciaRisk,
        icon: Icons.face_retouching_natural,
        impact: copy.scalpImpact,
        exams: copy.scalpExams,
        mitigation: copy.scalpMitigation,
      ),
      _OrganRisk(
        id: 'cardio',
        number: 6,
        name: copy.cardioName,
        badge: hasSuppressive ? copy.cardioBadge : copy.cardioMonitorBadge,
        pin: const Offset(0.525, 0.27),
        isLeft: false,
        risk: cardioRisk,
        icon: Icons.favorite_outline_rounded,
        impact: copy.cardioImpact,
        exams: copy.cardioExams,
        mitigation: copy.cardioMitigation,
      ),
      _OrganRisk(
        id: 'tgi',
        number: 7,
        name: copy.giName,
        badge: hasGlp1 ? copy.giGlp1Badge : copy.balancedBadge,
        pin: const Offset(0.54, 0.425),
        isLeft: false,
        risk: giRisk,
        icon: Icons.restaurant_outlined,
        impact: hasGlp1 ? copy.giGlp1Impact : copy.giCleanImpact,
        exams: copy.giExams,
        mitigation: copy.giMitigation,
      ),
      _OrganRisk(
        id: 'pele',
        number: 8,
        name: copy.skinName,
        badge: hasAndrogenic ? copy.skinBadge : copy.lowImpactBadge,
        pin: const Offset(0.63, 0.63),
        isLeft: false,
        risk: skinRisk,
        icon: Icons.spa_outlined,
        impact: copy.skinImpact,
        exams: copy.skinExams,
        mitigation: copy.skinMitigation,
      ),
    ];
  }

  void _showOrganDetails(_OrganRisk organ, _MapCopy copy) {
    setState(() => _selectedOrganId = organ.id);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF0B1220),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          left: 18,
          right: 18,
          top: 18,
          bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Row(
              children: <Widget>[
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: organ.riskColor.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(organ.icon, color: organ.riskColor, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        organ.name,
                        style: const TextStyle(
                          color: Color(0xFFE2E8F0),
                          fontSize: 16.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: organ.riskColor.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: organ.riskColor.withValues(alpha: 0.45),
                          ),
                        ),
                        child: Text(
                          organ.badge,
                          style: TextStyle(
                            color: organ.riskColor,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: Color(0xFF94A3B8)),
                  onPressed: () => Navigator.pop(ctx),
                ),
              ],
            ),
            const Divider(color: Color(0xFF1E293B), height: 24),
            _buildDetailBox(copy.impactTitle, organ.impact, Icons.info_outline),
            const SizedBox(height: 10),
            _buildDetailBox(copy.examsTitle, organ.exams, Icons.biotech),
            const SizedBox(height: 10),
            _buildDetailBox(
              copy.mitigationTitle,
              organ.mitigation,
              Icons.shield_outlined,
            ),
            const SizedBox(height: 18),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF1E293B),
                foregroundColor: const Color(0xFFE2E8F0),
              ),
              onPressed: () => Navigator.pop(ctx),
              icon: const Icon(Icons.check),
              label: Text(copy.closeBtn),
            ),
          ],
        ),
      ),
    ).whenComplete(() {
      if (mounted) {
        setState(() => _selectedOrganId = null);
      }
    });
  }

  Widget _buildDetailBox(String title, String content, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF1E293B)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Icon(icon, color: const Color(0xFF22D3EE), size: 16),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF94A3B8),
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text(
            content,
            style: const TextStyle(
              color: Color(0xFFCBD5E1),
              fontSize: 12.8,
              height: 1.38,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnatomyStage(
    List<_OrganRisk> organs,
    double width,
    double height,
    _MapCopy copy, {
    required bool showNumbers,
  }) {
    final asset = _isMale ? _maleAsset : _femaleAsset;
    return SizedBox(
      width: width,
      height: height,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                asset,
                fit: BoxFit.contain,
                errorBuilder: (ctx, error, stack) => Center(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      'Asset não encontrado:\n$asset',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xFFF87171),
                        fontSize: 11,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          for (final organ in organs)
            Positioned(
              left: (width * organ.pin.dx) - (showNumbers ? 12 : 7),
              top: (height * organ.pin.dy) - (showNumbers ? 12 : 7),
              child: GestureDetector(
                onTap: () => _showOrganDetails(organ, copy),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: showNumbers
                      ? (_selectedOrganId == organ.id ? 26 : 24)
                      : (_selectedOrganId == organ.id ? 16 : 14),
                  height: showNumbers
                      ? (_selectedOrganId == organ.id ? 26 : 24)
                      : (_selectedOrganId == organ.id ? 16 : 14),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: organ.riskColor,
                    border: Border.all(
                      color: _selectedOrganId == organ.id
                          ? Colors.white
                          : const Color(0xFF0B1220),
                      width: _selectedOrganId == organ.id ? 2.2 : 1.5,
                    ),
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                        color: organ.riskColor.withValues(alpha: 0.65),
                        blurRadius: _selectedOrganId == organ.id ? 10 : 5,
                      ),
                    ],
                  ),
                  child: showNumbers
                      ? Text(
                          '${organ.number}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w800,
                          ),
                        )
                      : null,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildOrganCard(
    _OrganRisk organ,
    _MapCopy copy, {
    bool compact = false,
  }) {
    final selected = _selectedOrganId == organ.id;
    return InkWell(
      onTap: () => _showOrganDetails(organ, copy),
      borderRadius: BorderRadius.circular(9),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 8 : 10,
          vertical: compact ? 7 : 8,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFF0B1220).withValues(alpha: 0.94),
          borderRadius: BorderRadius.circular(9),
          border: Border.all(
            color: selected
                ? const Color(0xFF22D3EE)
                : organ.riskColor.withValues(alpha: 0.55),
            width: selected ? 1.8 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Row(
              children: <Widget>[
                Container(
                  width: 18,
                  height: 18,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: organ.riskColor,
                  ),
                  child: Text(
                    '${organ.number}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 9.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    organ.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFFF1F5F9),
                      fontSize: 10.8,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 3),
            Text(
              organ.badge,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: organ.riskColor,
                fontSize: 9.6,
                fontWeight: FontWeight.w600,
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWideLayout(
    List<_OrganRisk> organs,
    double totalWidth,
    _MapCopy copy,
  ) {
    const double stageHeight = 390;
    const double imgWidth = 220;
    final double sideWidth = (totalWidth - imgWidth - 36) / 2;
    final double imgLeft = sideWidth + 18;

    final leftOrgans = organs.where((o) => o.isLeft).toList(growable: false);
    final rightOrgans = organs.where((o) => !o.isLeft).toList(growable: false);

    return SizedBox(
      height: stageHeight,
      child: Stack(
        children: <Widget>[
          Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(
                painter: _ConnectorLinesPainter(
                  leftOrgans: leftOrgans,
                  rightOrgans: rightOrgans,
                  leftEdgeX: sideWidth,
                  rightEdgeX: imgLeft + imgWidth + 18,
                  imgLeft: imgLeft,
                  imgWidth: imgWidth,
                  height: stageHeight,
                  selectedId: _selectedOrganId,
                ),
              ),
            ),
          ),
          Row(
            children: <Widget>[
              SizedBox(
                width: sideWidth,
                height: stageHeight,
                child: Column(
                  children: <Widget>[
                    for (final o in leftOrgans)
                      Expanded(child: Center(child: _buildOrganCard(o, copy))),
                  ],
                ),
              ),
              const SizedBox(width: 18),
              _buildAnatomyStage(
                organs,
                imgWidth,
                stageHeight,
                copy,
                showNumbers: false,
              ),
              const SizedBox(width: 18),
              SizedBox(
                width: sideWidth,
                height: stageHeight,
                child: Column(
                  children: <Widget>[
                    for (final o in rightOrgans)
                      Expanded(child: Center(child: _buildOrganCard(o, copy))),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMobileLayout(List<_OrganRisk> organs, _MapCopy copy) {
    final rows = <Widget>[];
    for (var i = 0; i < organs.length; i += 2) {
      rows.add(
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Expanded(child: _buildOrganCard(organs[i], copy, compact: true)),
              const SizedBox(width: 8),
              Expanded(
                child: i + 1 < organs.length
                    ? _buildOrganCard(organs[i + 1], copy, compact: true)
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      );
      if (i + 2 < organs.length) rows.add(const SizedBox(height: 8));
    }

    return Column(
      children: <Widget>[
        Center(
          child: _buildAnatomyStage(organs, 220, 390, copy, showNumbers: true),
        ),
        const SizedBox(height: 14),
        ...rows,
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final copy = _MapCopy.current();
    final text = Theme.of(context).textTheme;
    final h = widget.result.heuristic;
    final riskScore = h.total;
    final gaugeColor = CycleFormat.hex(h.colorHex);
    final riskLabel = riskLevelLabel(h.level);
    final organs = _buildOrgans(copy);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Row(
              children: <Widget>[
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF06B6D4).withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.accessibility_new_rounded,
                    color: Color(0xFF22D3EE),
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        copy.title,
                        style: text.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFFE2E8F0),
                        ),
                      ),
                      Text(
                        copy.subtitle,
                        style: const TextStyle(
                          fontSize: 11.5,
                          color: Color(0xFF94A3B8),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFF0F172A),
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.all(3),
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: InkWell(
                      onTap: () => setState(() => _isMale = true),
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: _isMale
                              ? const Color(0xFF06B6D4).withValues(alpha: 0.18)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(8),
                          border: _isMale
                              ? Border.all(
                                  color: const Color(0xFF06B6D4)
                                      .withValues(alpha: 0.45),
                                )
                              : null,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            Icon(
                              Icons.male,
                              size: 16,
                              color: _isMale
                                  ? const Color(0xFF22D3EE)
                                  : const Color(0xFF64748B),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              copy.male,
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: _isMale
                                    ? const Color(0xFF22D3EE)
                                    : const Color(0xFF64748B),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: InkWell(
                      onTap: () => setState(() => _isMale = false),
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: !_isMale
                              ? const Color(0xFFF43F5E).withValues(alpha: 0.18)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(8),
                          border: !_isMale
                              ? Border.all(
                                  color: const Color(0xFFF43F5E)
                                      .withValues(alpha: 0.45),
                                )
                              : null,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            Icon(
                              Icons.female,
                              size: 16,
                              color: !_isMale
                                  ? const Color(0xFFFB7185)
                                  : const Color(0xFF64748B),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              copy.female,
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: !_isMale
                                    ? const Color(0xFFFB7185)
                                    : const Color(0xFF64748B),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
              decoration: BoxDecoration(
                color: const Color(0xFF0F172A),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: gaugeColor.withValues(alpha: 0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 8,
                    runSpacing: 4,
                    children: <Widget>[
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Icon(
                            Icons.warning_amber_rounded,
                            color: gaugeColor,
                            size: 15,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            copy.riskIndexLabel,
                            style: const TextStyle(
                              color: Color(0xFF94A3B8),
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        '$riskScore/100 • $riskLabel',
                        style: TextStyle(
                          color: gaugeColor,
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: (riskScore / 100.0).clamp(0.0, 1.0),
                      minHeight: 6,
                      backgroundColor: const Color(0xFF1E293B),
                      valueColor: AlwaysStoppedAnimation<Color>(gaugeColor),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF070B14),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFF1E293B)),
              ),
              child: LayoutBuilder(
                builder: (ctx, constraints) {
                  if (constraints.maxWidth >= 560) {
                    return _buildWideLayout(organs, constraints.maxWidth, copy);
                  }
                  return _buildMobileLayout(organs, copy);
                },
              ),
            ),
            if (h.flags.isNotEmpty) ...<Widget>[
              const SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF0F172A),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFF1E293B)),
                ),
                child: Theme(
                  data: Theme.of(context)
                      .copyWith(dividerColor: Colors.transparent),
                  child: ExpansionTile(
                    initiallyExpanded: true,
                    shape: const Border(),
                    collapsedShape: const Border(),
                    iconColor: const Color(0xFFFBBF24),
                    collapsedIconColor: const Color(0xFF94A3B8),
                    tilePadding: const EdgeInsets.symmetric(horizontal: 12),
                    childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                    title: Row(
                      children: <Widget>[
                        const Icon(
                          Icons.warning_amber_rounded,
                          size: 16,
                          color: Color(0xFFFBBF24),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            copy.alertsBoxTitle,
                            style: const TextStyle(
                              color: Color(0xFFE2E8F0),
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    children: <Widget>[
                      for (final flag in h.flags.take(4))
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              const Text(
                                '• ',
                                style: TextStyle(
                                  color: Color(0xFFFBBF24),
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  flagText(flag, h).title,
                                  style: const TextStyle(
                                    color: Color(0xFFCBD5E1),
                                    fontSize: 11.5,
                                    height: 1.32,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
            const SizedBox(height: 10),
            Row(
              children: <Widget>[
                const Icon(
                  Icons.touch_app_outlined,
                  size: 14,
                  color: Color(0xFF22D3EE),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    copy.tapHint,
                    style: const TextStyle(
                      fontSize: 10.8,
                      color: Color(0xFF94A3B8),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

enum _RiskSeverity { low, medium, high, critical }

class _OrganRisk {
  const _OrganRisk({
    required this.id,
    required this.number,
    required this.name,
    required this.badge,
    required this.pin,
    required this.isLeft,
    required this.risk,
    required this.icon,
    required this.impact,
    required this.exams,
    required this.mitigation,
  });

  final String id;
  final int number;
  final String name;
  final String badge;
  final Offset pin;
  final bool isLeft;
  final _RiskSeverity risk;
  final IconData icon;
  final String impact;
  final String exams;
  final String mitigation;

  Color get riskColor {
    switch (risk) {
      case _RiskSeverity.low:
        return const Color(0xFF10B981);
      case _RiskSeverity.medium:
        return const Color(0xFFF59E0B);
      case _RiskSeverity.high:
        return const Color(0xFFF97316);
      case _RiskSeverity.critical:
        return const Color(0xFFEF4444);
    }
  }
}

class _ConnectorLinesPainter extends CustomPainter {
  const _ConnectorLinesPainter({
    required this.leftOrgans,
    required this.rightOrgans,
    required this.leftEdgeX,
    required this.rightEdgeX,
    required this.imgLeft,
    required this.imgWidth,
    required this.height,
    required this.selectedId,
  });

  final List<_OrganRisk> leftOrgans;
  final List<_OrganRisk> rightOrgans;
  final double leftEdgeX;
  final double rightEdgeX;
  final double imgLeft;
  final double imgWidth;
  final double height;
  final String? selectedId;

  @override
  void paint(Canvas canvas, Size size) {
    void drawGroup(List<_OrganRisk> list, double cardEdgeX) {
      for (var i = 0; i < list.length; i++) {
        final o = list[i];
        final isSel = o.id == selectedId;
        final cardY = ((i + 0.5) / list.length) * height;
        final pinPos = Offset(imgLeft + imgWidth * o.pin.dx, height * o.pin.dy);
        final midX = (cardEdgeX + pinPos.dx) / 2;

        final paint = Paint()
          ..color = o.riskColor.withValues(alpha: isSel ? 0.95 : 0.65)
          ..strokeWidth = isSel ? 2.0 : 1.2
          ..style = PaintingStyle.stroke;

        final path = Path()
          ..moveTo(cardEdgeX, cardY)
          ..lineTo(midX, cardY)
          ..lineTo(pinPos.dx, pinPos.dy);
        canvas.drawPath(path, paint);
      }
    }

    drawGroup(leftOrgans, leftEdgeX);
    drawGroup(rightOrgans, rightEdgeX);
  }

  @override
  bool shouldRepaint(covariant _ConnectorLinesPainter oldDelegate) =>
      oldDelegate.selectedId != selectedId ||
      oldDelegate.leftEdgeX != leftEdgeX ||
      oldDelegate.rightEdgeX != rightEdgeX ||
      oldDelegate.height != height;
}

class _MapCopy {
  const _MapCopy({
    required this.title,
    required this.subtitle,
    required this.male,
    required this.female,
    required this.riskIndexLabel,
    required this.alertsBoxTitle,
    required this.tapHint,
    required this.impactTitle,
    required this.examsTitle,
    required this.mitigationTitle,
    required this.closeBtn,
    required this.noSuppression,
    required this.balancedBadge,
    required this.lowImpactBadge,
    required this.hptMaleName,
    required this.hptFemaleName,
    required this.hptSuppressed,
    required this.hptImpact,
    required this.hptCleanImpact,
    required this.hptMaleExams,
    required this.hptFemaleExams,
    required this.hptMitigation,
    required this.liverName,
    required this.liverOralBadge,
    required this.liverCleanBadge,
    required this.liverOralImpact,
    required this.liverCleanImpact,
    required this.liverExams,
    required this.liverOralMitigation,
    required this.liverCleanMitigation,
    required this.renalName,
    required this.renalBadge,
    required this.renalImpact,
    required this.renalExams,
    required this.renalMitigation,
    required this.reproMaleName,
    required this.reproFemaleName,
    required this.repro19NorBadge,
    required this.reproMaleBadge,
    required this.reproFemaleBadge,
    required this.reproMaleImpact,
    required this.reproFemaleImpact,
    required this.reproMaleExams,
    required this.reproFemaleExams,
    required this.reproMaleMitigation,
    required this.reproFemaleMitigation,
    required this.scalpName,
    required this.scalpBadge,
    required this.scalpImpact,
    required this.scalpExams,
    required this.scalpMitigation,
    required this.cardioName,
    required this.cardioBadge,
    required this.cardioMonitorBadge,
    required this.cardioImpact,
    required this.cardioExams,
    required this.cardioMitigation,
    required this.giName,
    required this.giGlp1Badge,
    required this.giGlp1Impact,
    required this.giCleanImpact,
    required this.giExams,
    required this.giMitigation,
    required this.skinName,
    required this.skinBadge,
    required this.skinImpact,
    required this.skinExams,
    required this.skinMitigation,
  });

  final String title;
  final String subtitle;
  final String male;
  final String female;
  final String riskIndexLabel;
  final String alertsBoxTitle;
  final String tapHint;
  final String impactTitle;
  final String examsTitle;
  final String mitigationTitle;
  final String closeBtn;
  final String noSuppression;
  final String balancedBadge;
  final String lowImpactBadge;
  final String hptMaleName;
  final String hptFemaleName;
  final String hptSuppressed;
  final String hptImpact;
  final String hptCleanImpact;
  final String hptMaleExams;
  final String hptFemaleExams;
  final String hptMitigation;
  final String liverName;
  final String liverOralBadge;
  final String liverCleanBadge;
  final String liverOralImpact;
  final String liverCleanImpact;
  final String liverExams;
  final String liverOralMitigation;
  final String liverCleanMitigation;
  final String renalName;
  final String renalBadge;
  final String renalImpact;
  final String renalExams;
  final String renalMitigation;
  final String reproMaleName;
  final String reproFemaleName;
  final String repro19NorBadge;
  final String reproMaleBadge;
  final String reproFemaleBadge;
  final String reproMaleImpact;
  final String reproFemaleImpact;
  final String reproMaleExams;
  final String reproFemaleExams;
  final String reproMaleMitigation;
  final String reproFemaleMitigation;
  final String scalpName;
  final String scalpBadge;
  final String scalpImpact;
  final String scalpExams;
  final String scalpMitigation;
  final String cardioName;
  final String cardioBadge;
  final String cardioMonitorBadge;
  final String cardioImpact;
  final String cardioExams;
  final String cardioMitigation;
  final String giName;
  final String giGlp1Badge;
  final String giGlp1Impact;
  final String giCleanImpact;
  final String giExams;
  final String giMitigation;
  final String skinName;
  final String skinBadge;
  final String skinImpact;
  final String skinExams;
  final String skinMitigation;

  static _MapCopy current() {
    switch (LocaleSettings.currentLocale.languageCode) {
      case 'en':
        return const _MapCopy(
          title: 'Heuristic Body Risk Map',
          subtitle: 'Anatomical projection based on the current protocol',
          male: 'MALE',
          female: 'FEMALE',
          riskIndexLabel: 'HEURISTIC RISK INDEX:',
          alertsBoxTitle: 'Alerts & Potential Risks',
          tapHint: 'Tap any organ card or marker for clinical details and suggested labs.',
          impactTitle: 'Estimated Clinical Impact',
          examsTitle: 'Suggested Lab Exams',
          mitigationTitle: 'Harm-Reduction Actions',
          closeBtn: 'Got it',
          noSuppression: 'No suppression',
          balancedBadge: 'Balanced',
          lowImpactBadge: 'Low impact',
          hptMaleName: 'Brain / HPT Axis',
          hptFemaleName: 'Brain / HPO Axis',
          hptSuppressed: 'LH/FSH suppression',
          hptImpact:
              'Negative feedback inhibition on the hypothalamus and pituitary.',
          hptCleanImpact:
              'No significant suppression of the hypothalamic-pituitary axis.',
          hptMaleExams: 'LH, FSH, Total Testosterone, Estradiol, Prolactin.',
          hptFemaleExams: 'LH, FSH, Estradiol, Progesterone, Prolactin.',
          hptMitigation: 'Discuss cycle length, monitoring, and post-cycle planning with your physician.',
          liverName: 'Liver / Hepatic',
          liverOralBadge: '17-AA stress',
          liverCleanBadge: 'Low / minimal',
          liverOralImpact: '17-alpha-alkylated metabolism may raise liver enzymes and lipids.',
          liverCleanImpact: 'No relevant 17-AA oral hepatotoxic load in the current protocol.',
          liverExams: 'AST, ALT, GGT, Bilirubin, Alkaline Phosphatase.',
          liverOralMitigation:
              'Limit duration, avoid alcohol, and monitor GGT/AST/ALT closely.',
          liverCleanMitigation: 'Routine baseline and periodic lab screening.',
          renalName: 'Kidneys / Renal',
          renalBadge: 'GFR & Hematocrit',
          renalImpact: 'Increased intraglomerular pressure risk if BP or hematocrit rises.',
          renalExams: 'Creatinine, Cystatin C, BUN, eGFR, Urinalysis.',
          renalMitigation:
              'Stay hydrated, control BP, and avoid unnecessary NSAIDs.',
          reproMaleName: 'Prostate & Testes',
          reproFemaleName: 'Uterus & Ovaries',
          repro19NorBadge: '19-Nor suppression',
          reproMaleBadge: 'Monitor PSA & volume',
          reproFemaleBadge: 'Virilization / cycle',
          reproMaleImpact: 'DHT activity on the prostate and reversible testicular suppression.',
          reproFemaleImpact: 'Risk of menstrual disruption and potentially irreversible virilization.',
          reproMaleExams: 'Total/Free PSA, LH/FSH, Total Testosterone.',
          reproFemaleExams: 'Estradiol, Progesterone, SHBG, Free Testosterone.',
          reproMaleMitigation:
              'Keep doses medically supervised and monitor PSA periodically.',
          reproFemaleMitigation: 'Avoid high-virilization compounds and stop immediately upon voice/hair changes.',
          scalpName: 'Scalp / Hairline',
          scalpBadge: 'DHT sensitivity',
          scalpImpact: 'Accelerated follicular miniaturization in genetically predisposed users.',
          scalpExams: 'DHT, Free Testosterone, Ferritin.',
          scalpMitigation: 'Discuss dermatological options with a qualified physician if needed.',
          cardioName: 'Heart / Vascular',
          cardioBadge: 'Lipids & BP load',
          cardioMonitorBadge: 'Routine BP check',
          cardioImpact: 'Potential dyslipidemia (low HDL / high LDL), elevated BP, and hematocrit.',
          cardioExams: 'Lipid Panel, CBC (Hematocrit), BP log, Echocardiogram.',
          cardioMitigation:
              'Regular cardio, BP tracking (<130/85), omega-3, and hydration.',
          giName: 'GI Tract',
          giGlp1Badge: 'Nausea / fullness (GLP-1)',
          giGlp1Impact:
              'Delayed gastric emptying and incretin-mediated early satiety.',
          giCleanImpact: 'No GLP-1 incretin slowing in the current protocol.',
          giExams:
              'Clinical symptoms, hydration; amylase/lipase if abdominal pain.',
          giMitigation: 'Smaller meals, adequate protein/hydration, and gradual titration.',
          skinName: 'Skin / Sebum',
          skinBadge: 'Acne / oiliness',
          skinImpact: 'Androgen stimulation of sebaceous glands.',
          skinExams: 'Clinical dermatological evaluation.',
          skinMitigation:
              'Gentle cleansing and dermatology follow-up if needed.',
        );
      case 'es':
        return const _MapCopy(
          title: 'Mapa Corporal de Riesgo Heurístico',
          subtitle: 'Proyección anatómica basada en el protocolo actual',
          male: 'MASCULINO',
          female: 'FEMENINO',
          riskIndexLabel: 'ÍNDICE DE RIESGO HEURÍSTICO:',
          alertsBoxTitle: 'Alertas y Riesgos Potenciales',
          tapHint: 'Toca cualquier órgano o marcador para ver detalles clínicos y exámenes.',
          impactTitle: 'Impacto Clínico Estimado',
          examsTitle: 'Exámenes Recomendados',
          mitigationTitle: 'Acciones de Reducción de Daños',
          closeBtn: 'Entendido',
          noSuppression: 'Sin supresión',
          balancedBadge: 'Equilibrado',
          lowImpactBadge: 'Bajo impacto',
          hptMaleName: 'Cerebro / Eje HPT',
          hptFemaleName: 'Cerebro / Eje HPO',
          hptSuppressed: 'Supresión LH/FSH',
          hptImpact: 'Inhibición por retroalimentación negativa en hipotálamo e hipófisis.',
          hptCleanImpact:
              'Sin supresión relevante del eje hipotálamo-hipófisis.',
          hptMaleExams: 'LH, FSH, Testosterona Total, Estradiol, Prolactina.',
          hptFemaleExams: 'LH, FSH, Estradiol, Progesterona, Prolactina.',
          hptMitigation: 'Evalúa duración, monitoreo y transición post-ciclo con tu médico.',
          liverName: 'Hígado / Hepático',
          liverOralBadge: 'Estrés 17-AA',
          liverCleanBadge: 'Leve / mínimo',
          liverOralImpact:
              'Metabolismo 17-alfa-alquilado: puede elevar enzimas hepáticas.',
          liverCleanImpact: 'Sin carga hepatotóxica oral 17-AA relevante en el protocolo actual.',
          liverExams: 'TGO, TGP, GGT, Bilirrubinas, Fosfatasa Alcalina.',
          liverOralMitigation:
              'Limitar semanas, evitar alcohol y vigilar GGT/TGO/TGP.',
          liverCleanMitigation: 'Controles periódicos de laboratorio.',
          renalName: 'Riñones / Renal',
          renalBadge: 'TFG y Hematocrito',
          renalImpact:
              'Riesgo de mayor presión glomerular si suben PA o hematocrito.',
          renalExams: 'Creatinina, Cistatina C, Urea, TFG, Orina.',
          renalMitigation: 'Hidratación constante, control de PA y evitar AINEs innecesarios.',
          reproMaleName: 'Próstata y Testículos',
          reproFemaleName: 'Útero y Ovarios',
          repro19NorBadge: 'Supresión 19-Nor',
          reproMaleBadge: 'Vigilar PSA y volumen',
          reproFemaleBadge: 'Virilización / ciclo',
          reproMaleImpact: 'Acción androgénica en próstata (DHT) y supresión testicular reversible.',
          reproFemaleImpact: 'Riesgo de alteración menstrual y virilización potencialmente irreversible.',
          reproMaleExams: 'PSA Total/Libre, LH/FSH, Testosterona Total.',
          reproFemaleExams:
              'Estradiol, Progesterona, SHBG, Testosterona Libre.',
          reproMaleMitigation:
              'Mantener seguimiento médico y controlar PSA periódicamente.',
          reproFemaleMitigation: 'Evitar compuestos altamente virilizantes y suspender ante cambios de voz.',
          scalpName: 'Cuero Cabelludo',
          scalpBadge: 'Sensibilidad DHT',
          scalpImpact:
              'Miniaturización folicular acelerada en personas predispuestas.',
          scalpExams: 'DHT, Testosterona Libre, Ferritina.',
          scalpMitigation:
              'Consultar opciones dermatológicas con un profesional de salud.',
          cardioName: 'Corazón / Vascular',
          cardioBadge: 'Lípidos y PA',
          cardioMonitorBadge: 'Control de PA',
          cardioImpact: 'Posible dislipidemia (bajo HDL / alto LDL), hipertensión y hematocrito alto.',
          cardioExams: 'Perfil Lipídico, Hemograma, PA y Ecocardiograma.',
          cardioMitigation:
              'Cardio regular, control de PA (<130/85), omega-3 e hidratación.',
          giName: 'Tracto GI',
          giGlp1Badge: 'Náuseas / saciedad (GLP-1)',
          giGlp1Impact:
              'Vaciamiento gástrico lento y saciedad precoz por incretinas.',
          giCleanImpact: 'Sin desaceleración gástrica GLP-1 en este protocolo.',
          giExams: 'Síntomas clínicos; amilasa/lipasa si hay dolor abdominal.',
          giMitigation: 'Comidas pequeñas, proteína e hidratación adecuadas y titulación gradual.',
          skinName: 'Piel y Glándulas',
          skinBadge: 'Acné / oleosidad',
          skinImpact: 'Estimulación androgénica de glándulas sebáceas.',
          skinExams: 'Evaluación dermatológica.',
          skinMitigation:
              'Higiene suave y seguimiento dermatológico si aplica.',
        );
      default:
        return const _MapCopy(
          title: 'Mapa Corporal de Risco Heurístico',
          subtitle: 'Projeção anatômica baseada no protocolo',
          male: 'MASCULINO',
          female: 'FEMININO',
          riskIndexLabel: 'ÍNDICE DE RISCO HEURÍSTICO:',
          alertsBoxTitle: 'Central de Alertas & Danos Potenciais',
          tapHint: 'Toque em qualquer órgão ou marcador para ver detalhamento clínico e exames recomendados.',
          impactTitle: 'Impacto Clínico Estimado',
          examsTitle: 'Exames Recomendados',
          mitigationTitle: 'Ações de Prevenção / Redução de Danos',
          closeBtn: 'Entendi',
          noSuppression: 'Sem supressão',
          balancedBadge: 'Equilibrado',
          lowImpactBadge: 'Baixo impacto',
          hptMaleName: 'Cérebro / Eixo HPT',
          hptFemaleName: 'Cérebro / Eixo HPO',
          hptSuppressed: 'Supressão LH/FSH',
          hptImpact: 'Inibição por feedback negativo no hipotálamo e hipófise.',
          hptCleanImpact: 'Sem supressão relevante do eixo hipotálamo-hipófise neste protocolo.',
          hptMaleExams: 'LH, FSH, Testosterona Total, Estradiol, Prolactina.',
          hptFemaleExams: 'LH, FSH, Estradiol, Progesterona, Prolactina.',
          hptMitigation: 'Monitorar tempo de uso, avaliar suporte médico e planejar transição pós-ciclo.',
          liverName: 'Fígado / Hepático',
          liverOralBadge: 'Crítico / 17-AA',
          liverCleanBadge: 'Leve / mínimo',
          liverOralImpact: 'Metabolismo 17-alfa-alquilado: maior risco de elevação enzimática e queda de HDL.',
          liverCleanImpact:
              'Sem sobrecarga oral 17-AA relevante no protocolo atual.',
          liverExams: 'TGO, TGP, GGT, Bilirrubinas, Fosfatase Alcalina.',
          liverOralMitigation: 'Limitar orais a 4–6 semanas, evitar álcool e acompanhar GGT/TGO/TGP.',
          liverCleanMitigation: 'Exames periódicos de triagem.',
          renalName: 'Rins / Função Renal',
          renalBadge: 'TFG & Hematócrito',
          renalImpact: 'Aumento da pressão intraglomerular em caso de retenção hídrica, hematócrito ou PA elevada.',
          renalExams: 'Creatinina, Cistatina C, Ureia, TFG, Urina.',
          renalMitigation: 'Hidratação constante, controle de PA e evitar uso desnecessário de AINEs.',
          reproMaleName: 'Próstata & Testículos',
          reproFemaleName: 'Útero & Ovários',
          repro19NorBadge: 'Supressão 19-Nor',
          reproMaleBadge: 'Monitorar PSA & volume',
          reproFemaleBadge: 'Virilização / ciclo',
          reproMaleImpact: 'Ação androgênica na próstata (DHT) e supressão testicular potencialmente prolongada.',
          reproFemaleImpact: 'Risco de irregularidade menstrual e virilização (voz, pelos, clitoromegalia).',
          reproMaleExams: 'PSA Total/Livre, LH/FSH, Testosterona Total.',
          reproFemaleExams:
              'Estradiol, Progesterona, SHBG, Testosterona Livre.',
          reproMaleMitigation:
              'Manter acompanhamento médico e dosar PSA periodicamente.',
          reproFemaleMitigation: 'Evitar compostos de alta virilização e interromper diante de alterações de voz ou pelos.',
          scalpName: 'Couro Cabeludo',
          scalpBadge: 'Alopecia / DHT',
          scalpImpact:
              'Miniaturização folicular acelerada em indivíduos predispostos.',
          scalpExams: 'DHT, Testosterona Livre, Ferritina.',
          scalpMitigation: 'Avaliar abordagem dermatológica com médico se houver queda acentuada.',
          cardioName: 'Coração / Vascular',
          cardioBadge: 'Lipídios & PA',
          cardioMonitorBadge: 'Checagem de PA',
          cardioImpact: 'Possível dislipidemia (queda de HDL / alta de LDL), elevação de PA e hematócrito.',
          cardioExams: 'Perfil Lipídico (HDL/LDL), Hemograma (Hematócrito), PA e Ecocardiograma.',
          cardioMitigation:
              'Cardio regular, controle de PA (MRPA), ômega-3 e hidratação.',
          giName: 'Trato GI',
          giGlp1Badge: 'Náusea / saciedade (GLP-1)',
          giGlp1Impact: 'Retardo do esvaziamento gástrico e saciedade precoce por ação incretínica.',
          giCleanImpact:
              'Sem lentificação gástrica por GLP-1 no protocolo atual.',
          giExams:
              'Sintomas clínicos; amilase/lipase em caso de dor abdominal.',
          giMitigation: 'Refeições fracionadas, proteína e água adequadas e titulação gradual.',
          skinName: 'Pele & Glândulas',
          skinBadge: 'Acne / oleosidade',
          skinImpact: 'Estimulação das glândulas sebáceas por andrógenos.',
          skinExams: 'Avaliação dermatológica.',
          skinMitigation:
              'Higiene suave e acompanhamento dermatológico se necessário.',
        );
    }
  }
}

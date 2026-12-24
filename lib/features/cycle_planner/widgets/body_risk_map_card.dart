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
  String? _selectedId;

  Color _tierColor(double ratio) {
    if (ratio > 0.75) return const Color(0xFFEF4444);
    if (ratio > 0.50) return const Color(0xFFF97316);
    if (ratio > 0.25) return const Color(0xFFF59E0B);
    return const Color(0xFF10B981);
  }

  String _tierLabel(double ratio, _BodyMapCopy copy) {
    if (ratio > 0.75) return copy.critical;
    if (ratio > 0.50) return copy.high;
    if (ratio > 0.25) return copy.moderate;
    return copy.low;
  }

  RiskBar? _findBar(HeuristicResult h, String id) {
    for (final b in h.bars) {
      if (b.id == id) return b;
    }
    return null;
  }

  List<_BodyZoneSpec> _buildZones(_BodyMapCopy copy) {
    final result = widget.result;
    final h = result.heuristic;
    final s = result.summary;
    final isFemale = result.config.sex == Sex.female;

    final has19Nor = result.compounds.any((r) => r.substance.is19Nor);
    final hasOral17aa = result.compounds.any((r) => r.substance.isOral17aa);
    final hasSuppressive =
        result.compounds.any((r) => r.substance.suppressionFactor > 0);
    final norNames = result.compounds
        .where((r) => r.substance.is19Nor)
        .map((r) => r.substance.shortName)
        .toSet()
        .join(', ');

    double ratioOf(RiskBar? bar) =>
        (bar == null || bar.max == 0) ? 0.0 : (bar.score / bar.max).clamp(0.0, 1.0);

    final aromBar = _findBar(h, 'aromatization');
    final liverBar = _findBar(h, 'liver');
    final compBar = _findBar(h, 'complexity');
    final supBar = _findBar(h, 'suppression');
    final fertBar = _findBar(h, 'fertility');

    final aromRatio = ratioOf(aromBar);
    final liverRatio = ratioOf(liverBar);
    final compRatio = ratioOf(compBar);
    final supRatio = ratioOf(supBar);
    final fertRatio = ratioOf(fertBar);

    final headDetail = !hasSuppressive
        ? copy.headNonSuppressive
        : (has19Nor
            ? '${aromLabel(h.aromLabelCode)} • ${copy.headNote19Nor}'
            : '${aromLabel(h.aromLabelCode)} • ${copy.headNote}');

    final liverDetail = hasOral17aa
        ? '${copy.liverScore}: ${CycleFormat.number(s.liverStress)} • ${copy.liverOralWarn}'
        : '${copy.liverScore}: ${CycleFormat.number(s.liverStress)} • ${copy.liverClean}';

    final heartDetail =
        '${result.compounds.length} ${copy.compoundsUnit} • ${CycleFormat.number(s.weeklyDosePerKg)} mg/kg\n${copy.heartNote}';

    final genitalDetail = !hasSuppressive
        ? copy.genitalNoSup
        : '${copy.indexLabel}: ${CycleFormat.number(s.suppressionIndex)} • ${isFemale ? copy.genitalFemaleNote : copy.genitalMaleNote}';

    final fertBase = fertilityLabel(h.fertilityLabel);
    final fertExtra = has19Nor
        ? copy.fertHas19Nor(norNames)
        : (hasSuppressive ? copy.fertNo19Nor : copy.fertNoSup);

    return <_BodyZoneSpec>[
      _BodyZoneSpec(
        id: 'head',
        number: 1,
        title: copy.headTitle,
        scoreText: '${aromBar?.score ?? 0}/${aromBar?.max ?? 20}',
        ratio: aromRatio,
        color: _tierColor(aromRatio),
        badge: _tierLabel(aromRatio, copy),
        detail: headDetail,
        pin: const Offset(0.50, 0.085),
      ),
      _BodyZoneSpec(
        id: 'heart',
        number: 2,
        title: copy.heartTitle,
        scoreText: '${compBar?.score ?? 0}/${compBar?.max ?? 15}',
        ratio: compRatio,
        color: _tierColor(compRatio),
        badge: _tierLabel(compRatio, copy),
        detail: heartDetail,
        pin: const Offset(0.54, 0.275),
      ),
      _BodyZoneSpec(
        id: 'liver',
        number: 3,
        title: copy.liverTitle,
        scoreText: '${liverBar?.score ?? 0}/${liverBar?.max ?? 25}',
        ratio: liverRatio,
        color: _tierColor(liverRatio),
        badge: _tierLabel(liverRatio, copy),
        detail: liverDetail,
        pin: const Offset(0.44, 0.355),
      ),
      _BodyZoneSpec(
        id: 'genital',
        number: 4,
        title: isFemale ? copy.genitalFemaleTitle : copy.genitalMaleTitle,
        scoreText: '${supBar?.score ?? 0}/${supBar?.max ?? 30}',
        ratio: supRatio,
        color: _tierColor(supRatio),
        badge: _tierLabel(supRatio, copy),
        detail: genitalDetail,
        pin: const Offset(0.50, 0.505),
      ),
      _BodyZoneSpec(
        id: 'fertility',
        number: 5,
        title: copy.fertTitle,
        scoreText: '${fertBar?.score ?? 0}/${fertBar?.max ?? 10}',
        ratio: fertRatio,
        color: _tierColor(fertRatio),
        badge: _tierLabel(fertRatio, copy),
        detail: '$fertBase\n$fertExtra',
        pin: const Offset(0.50, 0.565),
      ),
    ];
  }

  void _toggleZone(String id) {
    setState(() {
      _selectedId = _selectedId == id ? null : id;
    });
  }

  @override
  Widget build(BuildContext context) {
    final copy = _BodyMapCopy.current();
    final isFemale = widget.result.config.sex == Sex.female;
    final h = widget.result.heuristic;
    final levelColor = CycleFormat.hex(h.colorHex);
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final zones = _buildZones(copy);

    final headZone = zones[0];
    final heartZone = zones[1];
    final liverZone = zones[2];
    final genitalZone = zones[3];
    final fertZone = zones[4];

    Widget silhouettePanel(double width, double height) {
      return SizedBox(
        width: width,
        height: height,
        child: Stack(
          clipBehavior: Clip.none,
          children: <Widget>[
            Positioned.fill(
              child: CustomPaint(
                painter: _BodySilhouettePainter(
                  isFemale: isFemale,
                  zones: zones,
                  selectedId: _selectedId,
                ),
              ),
            ),
            for (final z in zones)
              Positioned(
                left: (width * z.pin.dx) - 13,
                top: (height * z.pin.dy) - 13,
                child: Semantics(
                  button: true,
                  label: z.title,
                  child: InkWell(
                    onTap: () => _toggleZone(z.id),
                    borderRadius: BorderRadius.circular(14),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      width: _selectedId == z.id ? 28 : 26,
                      height: _selectedId == z.id ? 28 : 26,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: z.color,
                        border: Border.all(
                          color: _selectedId == z.id
                              ? Colors.white
                              : const Color(0xFF0B1220),
                          width: _selectedId == z.id ? 2.5 : 1.5,
                        ),
                        boxShadow: <BoxShadow>[
                          BoxShadow(
                            color: z.color.withValues(alpha: 0.55),
                            blurRadius: _selectedId == z.id ? 12 : 6,
                          ),
                        ],
                      ),
                      child: Text(
                        '${z.number}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      );
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Wrap(
              spacing: 8,
              runSpacing: 6,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: <Widget>[
                Text(
                  isFemale ? copy.titleFemale : copy.titleMale,
                  style: text.titleMedium,
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  decoration: BoxDecoration(
                    color: levelColor.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: levelColor.withValues(alpha: 0.45),
                    ),
                  ),
                  child: Text(
                    '${riskLevelLabel(h.level)} • ${copy.scorePrefix} ${h.total}/100',
                    style: TextStyle(
                      color: levelColor,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              copy.subtitle,
              style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF0B1220),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFF1E293B)),
              ),
              child: Column(
                children: <Widget>[
                  LayoutBuilder(
                    builder: (context, constraints) {
                      if (constraints.maxWidth >= 680) {
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: <Widget>[
                            Expanded(
                              flex: 3,
                              child: Column(
                                children: <Widget>[
                                  _ZoneInfoCard(
                                    zone: headZone,
                                    selected: _selectedId == headZone.id,
                                    onTap: () => _toggleZone(headZone.id),
                                  ),
                                  const SizedBox(height: 10),
                                  _ZoneInfoCard(
                                    zone: liverZone,
                                    selected: _selectedId == liverZone.id,
                                    onTap: () => _toggleZone(liverZone.id),
                                  ),
                                  const SizedBox(height: 10),
                                  _ZoneInfoCard(
                                    zone: genitalZone,
                                    selected: _selectedId == genitalZone.id,
                                    onTap: () => _toggleZone(genitalZone.id),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12),
                              child: silhouettePanel(185, 360),
                            ),
                            Expanded(
                              flex: 3,
                              child: Column(
                                children: <Widget>[
                                  _ZoneInfoCard(
                                    zone: heartZone,
                                    selected: _selectedId == heartZone.id,
                                    onTap: () => _toggleZone(heartZone.id),
                                  ),
                                  const SizedBox(height: 10),
                                  _ZoneInfoCard(
                                    zone: fertZone,
                                    selected: _selectedId == fertZone.id,
                                    onTap: () => _toggleZone(fertZone.id),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      }

                      return Column(
                        children: <Widget>[
                          Center(child: silhouettePanel(170, 315)),
                          const SizedBox(height: 12),
                          for (final z in zones) ...<Widget>[
                            _ZoneInfoCard(
                              zone: z,
                              selected: _selectedId == z.id,
                              onTap: () => _toggleZone(z.id),
                            ),
                            if (z != zones.last) const SizedBox(height: 8),
                          ],
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                  const Divider(height: 1, color: Color(0xFF1E293B)),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 12,
                    runSpacing: 6,
                    alignment: WrapAlignment.center,
                    children: <Widget>[
                      _RiskLegendItem(
                        color: const Color(0xFF10B981),
                        label: copy.low,
                      ),
                      _RiskLegendItem(
                        color: const Color(0xFFF59E0B),
                        label: copy.moderate,
                      ),
                      _RiskLegendItem(
                        color: const Color(0xFFF97316),
                        label: copy.high,
                      ),
                      _RiskLegendItem(
                        color: const Color(0xFFEF4444),
                        label: copy.critical,
                      ),
                    ],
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

class _BodyZoneSpec {
  const _BodyZoneSpec({
    required this.id,
    required this.number,
    required this.title,
    required this.scoreText,
    required this.ratio,
    required this.color,
    required this.badge,
    required this.detail,
    required this.pin,
  });

  final String id;
  final int number;
  final String title;
  final String scoreText;
  final double ratio;
  final Color color;
  final String badge;
  final String detail;
  final Offset pin;
}

class _ZoneInfoCard extends StatelessWidget {
  const _ZoneInfoCard({
    required this.zone,
    required this.selected,
    required this.onTap,
  });

  final _BodyZoneSpec zone;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        width: double.infinity,
        padding: const EdgeInsets.all(11),
        decoration: BoxDecoration(
          color: zone.color.withValues(alpha: selected ? 0.16 : 0.08),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: zone.color.withValues(alpha: selected ? 0.9 : 0.4),
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Container(
                  width: 20,
                  height: 20,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: zone.color,
                  ),
                  child: Text(
                    '${zone.number}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    zone.title,
                    style: const TextStyle(
                      color: Color(0xFFE2E8F0),
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
              decoration: BoxDecoration(
                color: zone.color.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                '${zone.badge} (${zone.scoreText})',
                style: TextStyle(
                  color: zone.color,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: 5),
            Text(
              zone.detail,
              style: const TextStyle(
                color: Color(0xFFCBD5E1),
                fontSize: 11,
                height: 1.32,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RiskLegendItem extends StatelessWidget {
  const _RiskLegendItem({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Container(
          width: 9,
          height: 9,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF94A3B8),
            fontSize: 10.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _BodySilhouettePainter extends CustomPainter {
  const _BodySilhouettePainter({
    required this.isFemale,
    required this.zones,
    required this.selectedId,
  });

  final bool isFemale;
  final List<_BodyZoneSpec> zones;
  final String? selectedId;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final bodyFill = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: <Color>[Color(0xFF1E293B), Color(0xFF0F172A)],
      ).createShader(Offset.zero & size);

    final bodyStroke = Paint()
      ..color = const Color(0xFF475569)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeJoin = StrokeJoin.round;

    // Cabeça
    final headCenter = Offset(w * 0.50, h * 0.082);
    canvas.drawOval(
      Rect.fromCenter(center: headCenter, width: w * 0.21, height: h * 0.125),
      bodyFill,
    );
    canvas.drawOval(
      Rect.fromCenter(center: headCenter, width: w * 0.21, height: h * 0.125),
      bodyStroke,
    );

    // Tronco, braços e pernas (masculino x feminino)
    final shoulderX = isFemale ? 0.26 : 0.21;
    final waistX = isFemale ? 0.365 : 0.35;
    final hipX = isFemale ? 0.295 : 0.325;
    final kneeX = isFemale ? 0.36 : 0.36;

    final body = Path()
      ..moveTo(w * 0.445, h * 0.145)
      ..lineTo(w * 0.555, h * 0.145)
      // Ombro e braço direito (da tela)
      ..quadraticBezierTo(w * (1 - shoulderX - 0.05), h * 0.165,
          w * (1 - shoulderX + 0.03), h * 0.21)
      ..lineTo(w * (1 - 0.09), h * 0.49)
      ..quadraticBezierTo(w * (1 - 0.065), h * 0.525, w * (1 - 0.115), h * 0.525)
      ..lineTo(w * (1 - 0.175), h * 0.495)
      ..lineTo(w * (1 - 0.26), h * 0.295)
      ..lineTo(w * (1 - 0.325), h * 0.305)
      // Cintura e quadril direito
      ..quadraticBezierTo(
          w * (1 - waistX), h * 0.40, w * (1 - hipX), h * 0.505)
      // Perna direita
      ..quadraticBezierTo(
          w * (1 - hipX - 0.01), h * 0.64, w * (1 - kneeX), h * 0.745)
      ..lineTo(w * (1 - 0.34), h * 0.945)
      ..quadraticBezierTo(
          w * (1 - 0.32), h * 0.975, w * (1 - 0.42), h * 0.975)
      ..quadraticBezierTo(
          w * (1 - 0.465), h * 0.97, w * (1 - 0.455), h * 0.92)
      ..lineTo(w * (1 - 0.465), h * 0.565)
      // Entrepierna
      ..quadraticBezierTo(w * 0.50, h * 0.545, w * 0.465, h * 0.565)
      // Perna esquerda
      ..lineTo(w * 0.455, h * 0.92)
      ..quadraticBezierTo(w * 0.465, h * 0.97, w * 0.42, h * 0.975)
      ..quadraticBezierTo(w * 0.32, h * 0.975, w * 0.34, h * 0.945)
      ..lineTo(w * kneeX, h * 0.745)
      ..quadraticBezierTo(w * (hipX + 0.01), h * 0.64, w * hipX, h * 0.505)
      // Cintura e quadril esquerdo
      ..quadraticBezierTo(w * waistX, h * 0.40, w * 0.325, h * 0.305)
      // Ombro e braço esquerdo
      ..lineTo(w * 0.26, h * 0.295)
      ..lineTo(w * 0.175, h * 0.495)
      ..quadraticBezierTo(w * 0.065, h * 0.525, w * 0.09, h * 0.49)
      ..lineTo(w * (shoulderX - 0.03), h * 0.21)
      ..quadraticBezierTo(
          w * (shoulderX + 0.05), h * 0.165, w * 0.445, h * 0.145)
      ..close();

    canvas.drawPath(body, bodyFill);
    canvas.drawPath(body, bodyStroke);

    // Linhas anatômicas sutis
    final guidePaint = Paint()
      ..color = const Color(0xFF334155).withValues(alpha: 0.7)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;
    canvas.drawLine(
      Offset(w * 0.50, h * 0.18),
      Offset(w * 0.50, h * 0.49),
      guidePaint,
    );
    canvas.drawArc(
      Rect.fromCenter(
          center: Offset(w * 0.50, h * 0.275), width: w * 0.28, height: h * 0.08),
      0.15,
      2.84,
      false,
      guidePaint,
    );

    // Halos luminosos para cada região avaliada
    for (final z in zones) {
      final center = Offset(w * z.pin.dx, h * z.pin.dy);
      final isSelected = selectedId == z.id;
      final glowRadius = isSelected ? 26.0 : 20.0;
      canvas.drawCircle(
        center,
        glowRadius,
        Paint()
          ..shader = RadialGradient(
            colors: <Color>[
              z.color.withValues(alpha: isSelected ? 0.55 : 0.34),
              z.color.withValues(alpha: 0.0),
            ],
          ).createShader(Rect.fromCircle(center: center, radius: glowRadius)),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _BodySilhouettePainter oldDelegate) {
    if (oldDelegate.isFemale != isFemale ||
        oldDelegate.selectedId != selectedId ||
        oldDelegate.zones.length != zones.length) {
      return true;
    }
    for (var i = 0; i < zones.length; i++) {
      if (oldDelegate.zones[i].color != zones[i].color) return true;
    }
    return false;
  }
}

class _BodyMapCopy {
  const _BodyMapCopy({
    required this.titleMale,
    required this.titleFemale,
    required this.subtitle,
    required this.scorePrefix,
    required this.low,
    required this.moderate,
    required this.high,
    required this.critical,
    required this.headTitle,
    required this.headNote,
    required this.headNote19Nor,
    required this.headNonSuppressive,
    required this.heartTitle,
    required this.heartNote,
    required this.compoundsUnit,
    required this.liverTitle,
    required this.liverScore,
    required this.liverOralWarn,
    required this.liverClean,
    required this.genitalMaleTitle,
    required this.genitalFemaleTitle,
    required this.genitalMaleNote,
    required this.genitalFemaleNote,
    required this.genitalNoSup,
    required this.indexLabel,
    required this.fertTitle,
    required this.fertNo19Nor,
    required this.fertNoSup,
    required this.fertHas19Nor,
  });

  final String titleMale;
  final String titleFemale;
  final String subtitle;
  final String scorePrefix;
  final String low;
  final String moderate;
  final String high;
  final String critical;
  final String headTitle;
  final String headNote;
  final String headNote19Nor;
  final String headNonSuppressive;
  final String heartTitle;
  final String heartNote;
  final String compoundsUnit;
  final String liverTitle;
  final String liverScore;
  final String liverOralWarn;
  final String liverClean;
  final String genitalMaleTitle;
  final String genitalFemaleTitle;
  final String genitalMaleNote;
  final String genitalFemaleNote;
  final String genitalNoSup;
  final String indexLabel;
  final String fertTitle;
  final String fertNo19Nor;
  final String fertNoSup;
  final String Function(String names) fertHas19Nor;

  static _BodyMapCopy current() {
    switch (LocaleSettings.currentLocale.languageCode) {
      case 'en':
        return _BodyMapCopy(
          titleMale: 'Heuristic Body Risk Map (Male)',
          titleFemale: 'Heuristic Body Risk Map (Female)',
          subtitle:
              'Tap any numbered marker or card to highlight attention zones (educational triage).',
          scorePrefix: 'Score',
          low: 'Low',
          moderate: 'Moderate',
          high: 'High',
          critical: 'Critical / Very High',
          headTitle: 'Head • Aromatization',
          headNote: 'Monitor Estradiol (E2), mood, and water retention.',
          headNote19Nor:
              'Monitor E2, prolactin, sleep, and mood (19-Nor present).',
          headNonSuppressive:
              'Non-aromatizing / peptide-only protocol: monitor glycemia and general well-being.',
          heartTitle: 'Heart • Load & Complexity',
          heartNote: 'Track BP (<130/85), HDL/LDL, and hematocrit.',
          compoundsUnit: 'compound(s)',
          liverTitle: 'Liver • Hepatic Load',
          liverScore: 'Oral hepatic index',
          liverOralWarn:
              '17-AA compound present: monitor AST/ALT/GGT and limit weeks.',
          liverClean: 'No relevant 17-AA oral compounds in stack.',
          genitalMaleTitle: 'Genital • HPT Suppression',
          genitalFemaleTitle: 'Reproductive • HPO Axis',
          genitalMaleNote: 'LH/FSH suppression and lower natural testosterone.',
          genitalFemaleNote:
              'Risk of menstrual disruption and virilization signs.',
          genitalNoSup: 'No suppressive compounds in current stack.',
          indexLabel: 'Index',
          fertTitle: 'Fertility & Axis',
          fertNo19Nor: 'No 19-Nor compound in current stack.',
          fertNoSup: 'No relevant gonadal suppression.',
          fertHas19Nor: (names) => '19-Nor present ($names): prolonged suppression.',
        );
      case 'es':
        return _BodyMapCopy(
          titleMale: 'Mapa Corporal de Riesgo (Masculino)',
          titleFemale: 'Mapa Corporal de Riesgo (Femenino)',
          subtitle:
              'Toca cualquier marcador numerado o tarjeta para destacar las zonas de atención.',
          scorePrefix: 'Score',
          low: 'Bajo',
          moderate: 'Moderado',
          high: 'Alto',
          critical: 'Crítico / Muy Alto',
          headTitle: 'Cabeza • Aromatización',
          headNote: 'Control de Estradiol (E2), ánimo y retención.',
          headNote19Nor:
              'Vigilar E2, prolactina, sueño y ánimo (19-Nor presente).',
          headNonSuppressive:
              'Protocolo sin esteroides aromatizantes: vigilar glucemia y bienestar general.',
          heartTitle: 'Corazón • Carga y Complejidad',
          heartNote: 'Controlar PA (<130/85), HDL/LDL y hematocrito.',
          compoundsUnit: 'compuesto(s)',
          liverTitle: 'Hígado • Sobrecarga Hepática',
          liverScore: 'Índice hepático oral',
          liverOralWarn:
              'Compuesto 17-AA presente: controlar TGO/TGP/GGT y limitar semanas.',
          liverClean: 'Sin orales 17-AA relevantes en el stack.',
          genitalMaleTitle: 'Genital • Supresión HPT',
          genitalFemaleTitle: 'Reproductivo • Eje HPO',
          genitalMaleNote: 'Inhibición de LH/FSH y producción natural.',
          genitalFemaleNote:
              'Riesgo de alteración menstrual y signos de virilización.',
          genitalNoSup: 'Sin compuestos supresores en el stack actual.',
          indexLabel: 'Índice',
          fertTitle: 'Fertilidad y Eje',
          fertNo19Nor: 'Sin compuesto 19-Nor en el stack actual.',
          fertNoSup: 'Sin supresión gonadal relevante.',
          fertHas19Nor: (names) => '19-Nor presente ($names): supresión prolongada.',
        );
      default:
        return _BodyMapCopy(
          titleMale: 'Mapa Corporal de Risco (Masculino)',
          titleFemale: 'Mapa Corporal de Risco (Feminino)',
          subtitle:
              'Toque em qualquer pino numerado ou card para destacar os focos de atenção (triagem educativa).',
          scorePrefix: 'Score',
          low: 'Baixo',
          moderate: 'Moderado',
          high: 'Alto',
          critical: 'Crítico / Muito Alto',
          headTitle: 'Cabeça • Aromatização',
          headNote: 'Controle de Estradiol (E2), humor e retenção.',
          headNote19Nor:
              'Monitorar E2, prolactina, sono e humor (19-Nor presente).',
          headNonSuppressive:
              'Protocolo sem esteroides aromatizantes: monitorar glicemia e bem-estar geral.',
          heartTitle: 'Coração • Carga & Complexidade',
          heartNote: 'Monitorar PA (<130/85), HDL/LDL e hematócrito.',
          compoundsUnit: 'composto(s)',
          liverTitle: 'Fígado • Sobrecarga Hepática',
          liverScore: 'Índice Hepático Oral',
          liverOralWarn:
              'Composto 17-AA presente: monitorar TGO/TGP/GGT e limitar semanas.',
          liverClean: 'Sem orais 17-AA relevantes no stack.',
          genitalMaleTitle: 'Genital • Supressão HPT',
          genitalFemaleTitle: 'Reprodutivo • Eixo HPO',
          genitalMaleNote: 'Inibição de LH/FSH e produção natural.',
          genitalFemaleNote:
              'Risco de alteração menstrual e sinais de virilização.',
          genitalNoSup: 'Sem compostos supressores no stack atual.',
          indexLabel: 'Índice',
          fertTitle: 'Fertilidade & Eixo',
          fertNo19Nor: 'Sem composto 19-Nor no stack atual.',
          fertNoSup: 'Sem supressão gonadal relevante.',
          fertHas19Nor: (names) => '19-Nor presente ($names): supressão prolongada.',
        );
    }
  }
}

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:controle_injetaveis/i18n/translations.g.dart';

import '../l10n/cycle_format.dart';
import '../l10n/cycle_texts.dart';
import '../models/catalog.dart';
import '../models/cycle_plan.dart';
import '../services/pk_engine.dart';

class CompoundEditorCard extends StatelessWidget {
  const CompoundEditorCard({
    super.key,
    required this.index,
    required this.item,
    required this.catalog,
    required this.route,
    required this.canRemove,
    required this.onChanged,
    required this.onCompoundChanged,
    required this.onRemove,
  });

  final int index;
  final CycleItem item;
  final Catalog catalog;
  final InjectionRoute route;
  final bool canRemove;
  final ValueChanged<CycleItem> onChanged;
  final ValueChanged<String> onCompoundChanged;
  final VoidCallback onRemove;

  static const String _headerPrefix = '__header__';

  @override
  Widget build(BuildContext context) {
    final tr = t.cyclePlanner;
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final hasCompound =
        item.compoundId.isNotEmpty && catalog.hasCompound(item.compoundId);
    final compound = hasCompound ? catalog.compoundById(item.compoundId) : null;
    final hasFrequency =
        item.frequencyId.isNotEmpty &&
        catalog.frequencies.any((f) => f.id == item.frequencyId);
    final lang = LocaleSettings.currentLocale.languageCode;
    final selectHint = lang == 'en'
        ? 'Select...'
        : (lang == 'es' ? 'Seleccionar...' : 'Selecione...');
    final requiredMsg = lang == 'en'
        ? 'Required'
        : (lang == 'es' ? 'Obligatorio' : 'Obrigatório');

    // Agrupa por categoria preservando a ordem do catálogo.
    final grouped = <String, List<Compound>>{};
    for (final c in catalog.compounds) {
      grouped.putIfAbsent(c.category, () => <Compound>[]).add(c);
    }
    final items = <DropdownMenuItem<String>>[];
    final selectedBuilders = <Widget>[];
    grouped.forEach((category, list) {
      items.add(
        DropdownMenuItem<String>(
          enabled: false,
          value: '$_headerPrefix$category',
          child: Text(
            categoryLabel(category),
            style: text.labelLarge?.copyWith(color: scheme.primary),
          ),
        ),
      );
      selectedBuilders.add(const SizedBox.shrink());
      for (final c in list) {
        items.add(
          DropdownMenuItem<String>(
            value: c.id,
            child: Text(c.name, overflow: TextOverflow.ellipsis),
          ),
        );
        selectedBuilders.add(Text(c.name, overflow: TextOverflow.ellipsis));
      }
    });

    String chipTitle = tr.compounds.itemTitle(index: index + 1);
    if (compound != null) {
      final viaLabel = compound.isIm ? route.code : compound.via;
      final effHalfLife = compound.multiEsters.isNotEmpty
          ? compound.multiEsters
                .map((e) => e.halfLifeDays)
                .reduce((a, b) => a > b ? a : b)
          : compound.halfLifeDays;
      final halfLife = compound.isIm && route == InjectionRoute.sc
          ? effHalfLife * subqHalfLifeMultiplier
          : effHalfLife;
      chipTitle =
          '$chipTitle • $viaLabel • '
          '${tr.compounds.halfLife(days: CycleFormat.number(halfLife))}';
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: scheme.surfaceContainerHighest,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: <Widget>[
                      Chip(
                        visualDensity: VisualDensity.compact,
                        label: Text(chipTitle, style: text.labelSmall),
                      ),
                      if (compound != null)
                        Chip(
                          visualDensity: VisualDensity.compact,
                          label: Text(
                            tr.compounds.ratio(
                              ratio: compound.anabolicAndrogenic,
                            ),
                            style: text.labelSmall,
                          ),
                        ),
                    ],
                  ),
                ),
                if (canRemove)
                  TextButton.icon(
                    onPressed: onRemove,
                    icon: const Icon(Icons.delete_outline, size: 18),
                    label: Text(tr.compounds.remove),
                    style: TextButton.styleFrom(foregroundColor: scheme.error),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              key: ValueKey<String>(
                '${item.uiKey}-compound-${item.compoundId}',
              ),
              initialValue: hasCompound ? item.compoundId : null,
              isExpanded: true,
              hint: Text(selectHint, overflow: TextOverflow.ellipsis),
              autovalidateMode: AutovalidateMode.onUserInteraction,
              items: items,
              selectedItemBuilder: (_) => selectedBuilders,
              decoration: InputDecoration(
                labelText: tr.compounds.substance,
                border: const OutlineInputBorder(),
              ),
              validator: (value) =>
                  (value == null ||
                      value.isEmpty ||
                      value.startsWith(_headerPrefix))
                  ? requiredMsg
                  : null,
              onChanged: (value) {
                if (value == null || value.startsWith(_headerPrefix)) return;
                onCompoundChanged(value);
              },
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              key: ValueKey<String>('${item.uiKey}-freq-${item.frequencyId}'),
              initialValue: hasFrequency ? item.frequencyId : null,
              isExpanded: true,
              hint: Text(selectHint, overflow: TextOverflow.ellipsis),
              autovalidateMode: AutovalidateMode.onUserInteraction,
              items: <DropdownMenuItem<String>>[
                for (final f in catalog.frequencies)
                  DropdownMenuItem<String>(
                    value: f.id,
                    child: Text(
                      frequencyLabel(f),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
              decoration: InputDecoration(
                labelText: tr.compounds.frequency,
                border: const OutlineInputBorder(),
              ),
              validator: (value) =>
                  (value == null || value.isEmpty) ? requiredMsg : null,
              onChanged: (value) {
                if (value != null) onChanged(item.copyWith(frequencyId: value));
              },
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Expanded(
                  flex: 3,
                  child: TextFormField(
                    key: ValueKey<String>(
                      '${item.uiKey}-dose-${item.compoundId}',
                    ),
                    initialValue: item.doseMg > 0
                        ? CycleFormat.number(item.doseMg)
                        : '',
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: <TextInputFormatter>[
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                    ],
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    decoration: InputDecoration(
                      labelText: tr.compounds.dose,
                      border: const OutlineInputBorder(),
                    ),
                    validator: (value) {
                      final v = CycleFormat.parseDecimal(value ?? '');
                      return (v == null || v <= 0)
                          ? tr.validation.positiveNumber
                          : null;
                    },
                    onChanged: (value) {
                      final v = CycleFormat.parseDecimal(value);
                      onChanged(
                        item.copyWith(doseMg: (v != null && v > 0) ? v : 0),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 2,
                  child: TextFormField(
                    key: ValueKey<String>('${item.uiKey}-start'),
                    initialValue: item.startWeek > 0
                        ? item.startWeek.toString()
                        : '',
                    keyboardType: TextInputType.number,
                    inputFormatters: <TextInputFormatter>[
                      FilteringTextInputFormatter.digitsOnly,
                    ],
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    decoration: InputDecoration(
                      labelText: tr.compounds.startWeek,
                      border: const OutlineInputBorder(),
                    ),
                    validator: (value) {
                      final v = int.tryParse(value ?? '');
                      return (v == null || v < 1)
                          ? tr.validation.integer
                          : null;
                    },
                    onChanged: (value) {
                      final v = int.tryParse(value);
                      onChanged(
                        item.copyWith(startWeek: (v != null && v >= 1) ? v : 0),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 2,
                  child: TextFormField(
                    key: ValueKey<String>('${item.uiKey}-end'),
                    initialValue: item.endWeek > 0
                        ? item.endWeek.toString()
                        : '',
                    keyboardType: TextInputType.number,
                    inputFormatters: <TextInputFormatter>[
                      FilteringTextInputFormatter.digitsOnly,
                    ],
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    decoration: InputDecoration(
                      labelText: tr.compounds.endWeek,
                      border: const OutlineInputBorder(),
                    ),
                    validator: (value) {
                      final v = int.tryParse(value ?? '');
                      if (v == null || v < 1) {
                        return tr.validation.integer;
                      }
                      if (item.startWeek > 0 && v < item.startWeek) {
                        return tr.validation.endBeforeStart;
                      }
                      return null;
                    },
                    onChanged: (value) {
                      final v = int.tryParse(value);
                      onChanged(
                        item.copyWith(endWeek: (v != null && v >= 1) ? v : 0),
                      );
                    },
                  ),
                ),
              ],
            ),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              controlAffinity: ListTileControlAffinity.leading,
              value: item.frontload,
              title: Text(tr.compounds.frontload, style: text.bodySmall),
              onChanged: (v) => onChanged(item.copyWith(frontload: v ?? false)),
            ),
            if (compound != null) ...<Widget>[
              const SizedBox(height: 8),
              _CompoundProfilePanel(compound: compound),
            ],
          ],
        ),
      ),
    );
  }
}

class _PanelCopy {
  const _PanelCopy({
    required this.anabolic,
    required this.androgenic,
    required this.aromatization,
    required this.rangeTag,
    required this.scaleNote,
    required this.hatchedNote,
    required this.sideEffectsTitle,
    required this.learnMoreTitle,
    required this.learnMoreBody,
    required this.antiE2Badge,
    required this.antiE2Desc,
    required this.zeroBadge,
    required this.zeroDesc,
    required this.lowBadge,
    required this.lowDesc,
    required this.modBadge,
    required this.modDesc,
    required this.modHighBadge,
    required this.modHighDesc,
    required this.highBadge,
    required this.highDesc,
    required this.veryHighBadge,
    required this.veryHighDesc,
    required this.nonSteroidNote,
  });

  final String anabolic;
  final String androgenic;
  final String aromatization;
  final String rangeTag;
  final String scaleNote;
  final String hatchedNote;
  final String sideEffectsTitle;
  final String learnMoreTitle;
  final String learnMoreBody;
  final String antiE2Badge;
  final String antiE2Desc;
  final String zeroBadge;
  final String zeroDesc;
  final String lowBadge;
  final String lowDesc;
  final String modBadge;
  final String modDesc;
  final String modHighBadge;
  final String modHighDesc;
  final String highBadge;
  final String highDesc;
  final String veryHighBadge;
  final String veryHighDesc;
  final String nonSteroidNote;

  static _PanelCopy current() {
    switch (LocaleSettings.currentLocale.languageCode) {
      case 'en':
        return const _PanelCopy(
          anabolic: 'Anabolic',
          androgenic: 'Androgenic',
          aromatization: 'Aromatization',
          rangeTag: 'range',
          scaleNote: 'Scale 0 – 630 (Vida/Hershberger)',
          hatchedNote: 'Hatched bar = ± range',
          sideEffectsTitle: 'Most common side effects of',
          learnMoreTitle: 'Understand the difference: Anabolism × Androgenicity × Aromatization',
          learnMoreBody:
              '• Anabolic: relative affinity for tissue-building signaling vs. Testosterone (100).\n'
              '• Androgenic: relative activity linked to DHT-like traits (hair loss, acne, virilization).\n'
              '• Aromatization: tendency to convert into estrogenic metabolites (E2), impacting water retention, BP, and gynecomastia.\n'
              'Note: Vida/Hershberger values come from preclinical assays (reference estimates, not linear in humans).',
          antiE2Badge: '0% (Anti-E2)',
          antiE2Desc:
              'Does not aromatize; may reduce or modulate Estradiol (E2).',
          zeroBadge: '0%',
          zeroDesc: 'No conversion via aromatase.',
          lowBadge: 'Low',
          lowDesc: 'Mild conversion to estrogens at typical doses.',
          modBadge: 'Moderate',
          modDesc:
              'Relevant conversion to Estradiol (E2); monitor with bloodwork.',
          modHighBadge: 'Moderate / High',
          modHighDesc: 'Converts via aromatase to Estradiol (E2): watch retention, BP, and gynecomastia.',
          highBadge: 'High',
          highDesc: 'Strong estrogenic activity; monitor E2, BP, and retention closely.',
          veryHighBadge: 'Very High',
          veryHighDesc: 'Intense estrogenic conversion/activity with high side-effect risk.',
          nonSteroidNote: 'Non-steroidal compound (peptide / GLP-1): Vida/Hershberger anabolic-androgenic scale does not apply.',
        );
      case 'es':
        return const _PanelCopy(
          anabolic: 'Anabólico',
          androgenic: 'Androgénico',
          aromatization: 'Aromatización',
          rangeTag: 'margen',
          scaleNote: 'Escala 0 – 630 (Vida/Hershberger)',
          hatchedNote: 'Franja rayada = margen ±',
          sideEffectsTitle: 'Efectos secundarios más comunes de',
          learnMoreTitle:
              'Entiende la diferencia: Anabolismo × Androgenia × Aromatización',
          learnMoreBody:
              '• Anabólico: referencia relativa de síntesis proteica frente a la Testosterona (100).\n'
              '• Androgénico: afinidad relativa ligada a rasgos tipo DHT (caída capilar, acné, virilización).\n'
              '• Aromatización: tendencia a convertirse en estrógeno (E2), influyendo en retención, PA y ginecomastia.\n'
              'Nota: los valores de Vida/Hershberger provienen de ensayos preclínicos (estimaciones relativas, no lineales en humanos).',
          antiE2Badge: '0% (Anti-E2)',
          antiE2Desc:
              'No aromatiza; puede reducir o modular el Estradiol (E2).',
          zeroBadge: '0%',
          zeroDesc: 'No convierte por aromatasa.',
          lowBadge: 'Baja',
          lowDesc: 'Conversión leve a estrógenos en dosis habituales.',
          modBadge: 'Moderada',
          modDesc:
              'Conversión relevante a Estradiol (E2); controlar con análisis.',
          modHighBadge: 'Moderada / Alta',
          modHighDesc: 'Convierte vía aromatasa en Estradiol (E2): atención a retención, PA y ginecomastia.',
          highBadge: 'Alta',
          highDesc: 'Fuerte actividad estrogénica; vigilar E2, PA y retención.',
          veryHighBadge: 'Muy Alta',
          veryHighDesc:
              'Conversión/actividad estrogénica intensa con alto riesgo.',
          nonSteroidNote: 'Compuesto no esteroideo (péptido / GLP-1): no aplica la escala anabólico-androgénica Vida/Hershberger.',
        );
      default:
        return const _PanelCopy(
          anabolic: 'Anabólico',
          androgenic: 'Androgênico',
          aromatization: 'Aromatização',
          rangeTag: 'margem',
          scaleNote: 'Escala 0 – 630 (Vida/Hershberger)',
          hatchedNote: 'Faixa hachurada = margem ±',
          sideEffectsTitle: 'Colaterais mais comuns de',
          learnMoreTitle:
              'Entenda a diferença: Anabolismo × Androgenia × Aromatização',
          learnMoreBody:
              '• Anabólico: referência relativa de construção muscular frente à Testosterona (100).\n'
              '• Androgênico: afinidade relativa ligada a características tipo DHT (queda capilar, acne, virilização).\n'
              '• Aromatização: tendência a converter em estrogênio (E2), impactando retenção, PA e ginecomastia.\n'
              'Nota: os índices de Vida/Hershberger vêm de ensaios pré-clínicos (estimativas de referência, não lineares em humanos).',
          antiE2Badge: '0% (Anti-E2)',
          antiE2Desc: 'Não aromatiza; pode reduzir/modular Estradiol (E2).',
          zeroBadge: '0%',
          zeroDesc: 'Não sofre conversão via aromatase.',
          lowBadge: 'Baixa',
          lowDesc: 'Conversão discreta em estrogênios em doses habituais.',
          modBadge: 'Moderada',
          modDesc:
              'Conversão relevante em Estradiol (E2); monitorar em exames.',
          modHighBadge: 'Moderada / Alta',
          modHighDesc: 'Converte via aromatase em Estradiol (E2): atenção a retenção, PA e ginecomastia.',
          highBadge: 'Alta',
          highDesc: 'Forte atividade estrogênica; atenção redobrada a E2, PA e retenção.',
          veryHighBadge: 'Muito Alta',
          veryHighDesc: 'Conversão/atividade estrogênica intensa com alto risco de colaterais.',
          nonSteroidNote: 'Composto não-esteroidal (peptídeo / GLP-1): não se aplica a escala anabólico-androgênica Vida/Hershberger.',
        );
    }
  }
}

typedef _MetricRange = ({double min, double max, String display, bool isRange});

typedef _AromSpec = ({double fill, String badge, Color color, String desc});

class _CompoundProfilePanel extends StatelessWidget {
  const _CompoundProfilePanel({required this.compound});

  final Compound compound;

  static const double _maxScale = 630.0;
  static const Color _panelBg = Color(0xFF0B1220);
  static const Color _panelBorder = Color(0xFF1E293B);
  static const Color _textMain = Color(0xFFE2E8F0);
  static const Color _textMuted = Color(0xFF94A3B8);
  static const Color _anabolicColor = Color(0xFF22D3EE);
  static const Color _androgenicColor = Color(0xFFF59E0B);

  static String _fmt(double v) =>
      v == v.roundToDouble() ? v.round().toString() : v.toStringAsFixed(1);

  static _MetricRange? _parseMetric(String raw) {
    final m = RegExp(r'^(\d+(?:\.\d+)?)(?:\s*-\s*(\d+(?:\.\d+)?))?$')
        .firstMatch(raw.trim());
    if (m == null) return null;
    final a = double.tryParse(m.group(1)!);
    if (a == null) return null;
    final bStr = m.group(2);
    if (bStr == null) {
      return (min: a, max: a, display: _fmt(a), isRange: false);
    }
    final b = double.tryParse(bStr) ?? a;
    final lo = math.min(a, b);
    final hi = math.max(a, b);
    return (
      min: lo,
      max: hi,
      display: '${_fmt(lo)} – ${_fmt(hi)}',
      isRange: hi > lo,
    );
  }

  static _AromSpec _aromSpec(double factor, _PanelCopy copy) {
    if (factor <= -0.1) {
      return (
        fill: 0.0,
        badge: copy.antiE2Badge,
        color: const Color(0xFF10B981),
        desc: copy.antiE2Desc,
      );
    }
    if (factor < 0.05) {
      return (
        fill: 0.0,
        badge: copy.zeroBadge,
        color: const Color(0xFF10B981),
        desc: copy.zeroDesc,
      );
    }
    if (factor <= 0.45) {
      return (
        fill: 0.24,
        badge: copy.lowBadge,
        color: const Color(0xFF38BDF8),
        desc: copy.lowDesc,
      );
    }
    if (factor <= 0.9) {
      return (
        fill: 0.46,
        badge: copy.modBadge,
        color: const Color(0xFFF59E0B),
        desc: copy.modDesc,
      );
    }
    if (factor <= 1.2) {
      return (
        fill: 0.62,
        badge: copy.modHighBadge,
        color: const Color(0xFFF472B6),
        desc: copy.modHighDesc,
      );
    }
    if (factor <= 1.6) {
      return (
        fill: 0.8,
        badge: copy.highBadge,
        color: const Color(0xFFF97316),
        desc: copy.highDesc,
      );
    }
    return (
      fill: 1.0,
      badge: copy.veryHighBadge,
      color: const Color(0xFFEF4444),
      desc: copy.veryHighDesc,
    );
  }

  Widget _ratioBadge(
    _MetricRange anabolic,
    _MetricRange androgenic,
    _PanelCopy copy,
  ) {
    final hasAnyRange = anabolic.isRange || androgenic.isRange;
    final ratioText = 'A:A ${anabolic.display} : ${androgenic.display}'
        .replaceAll(' ', '');
    final spacedRatio = 'A:A ${anabolic.display} : ${androgenic.display}';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF334155)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            spacedRatio.length > 22 ? ratioText : spacedRatio,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: _textMain,
              fontSize: 12,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            copy.scaleNote,
            textAlign: TextAlign.center,
            style: const TextStyle(color: _textMuted, fontSize: 10),
          ),
          if (hasAnyRange) ...<Widget>[
            const SizedBox(height: 2),
            Text(
              copy.hatchedNote,
              textAlign: TextAlign.center,
              style: const TextStyle(color: _anabolicColor, fontSize: 10),
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final copy = _PanelCopy.current();
    final parts = compound.anabolicAndrogenic.split(':');
    final anabolic = parts.length == 2 ? _parseMetric(parts[0]) : null;
    final androgenic = parts.length == 2 ? _parseMetric(parts[1]) : null;
    final hasBars = anabolic != null && androgenic != null;
    final arom = _aromSpec(compound.aromatizationFactor, copy);
    final profile = compound.clinicalProfile;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _panelBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _panelBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          if (hasBars) ...<Widget>[
            LayoutBuilder(
              builder: (context, constraints) {
                final barsColumn = Column(
                  children: <Widget>[
                    _MetricBarRow(
                      icon: Icons.fitness_center_rounded,
                      label: copy.anabolic,
                      rangeTag: copy.rangeTag,
                      metric: anabolic,
                      maxScale: _maxScale,
                      color: _anabolicColor,
                    ),
                    const SizedBox(height: 10),
                    _MetricBarRow(
                      icon: Icons.male_rounded,
                      label: copy.androgenic,
                      rangeTag: copy.rangeTag,
                      metric: androgenic,
                      maxScale: _maxScale,
                      color: _androgenicColor,
                    ),
                    const SizedBox(height: 10),
                    _AromatizationBarRow(label: copy.aromatization, spec: arom),
                  ],
                );

                if (constraints.maxWidth >= 500) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Expanded(child: barsColumn),
                      const SizedBox(width: 14),
                      _ratioBadge(anabolic, androgenic, copy),
                    ],
                  );
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    barsColumn,
                    const SizedBox(height: 10),
                    _ratioBadge(anabolic, androgenic, copy),
                  ],
                );
              },
            ),
          ] else ...<Widget>[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Icon(
                  Icons.biotech_rounded,
                  size: 18,
                  color: _anabolicColor,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        profile?.classe.isNotEmpty == true
                            ? profile!.classe
                            : compound.anabolicAndrogenic,
                        style: const TextStyle(
                          color: _textMain,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        profile?.mecanismo.isNotEmpty == true
                            ? profile!.mecanismo
                            : copy.nonSteroidNote,
                        style: const TextStyle(
                          color: _textMuted,
                          fontSize: 11.5,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
          if (compound.sideEffects.isNotEmpty) ...<Widget>[
            const Divider(height: 22, color: _panelBorder),
            Row(
              children: <Widget>[
                const Icon(
                  Icons.warning_amber_rounded,
                  size: 15,
                  color: Color(0xFFF59E0B),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    '${copy.sideEffectsTitle} ${compound.shortName}:',
                    style: const TextStyle(
                      color: Color(0xFFFBBF24),
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            for (final s in compound.sideEffects)
              Padding(
                padding: const EdgeInsets.only(bottom: 3),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const Text(
                      '• ',
                      style: TextStyle(color: _textMuted, fontSize: 11.5),
                    ),
                    Expanded(
                      child: Text(
                        s,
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
          if (hasBars) ...<Widget>[
            const SizedBox(height: 4),
            Theme(
              data: Theme.of(context)
                  .copyWith(dividerColor: Colors.transparent),
              child: ExpansionTile(
                tilePadding: EdgeInsets.zero,
                childrenPadding: const EdgeInsets.only(bottom: 4),
                dense: true,
                visualDensity: VisualDensity.compact,
                iconColor: _anabolicColor,
                collapsedIconColor: _anabolicColor,
                shape: const Border(),
                collapsedShape: const Border(),
                title: Row(
                  children: <Widget>[
                    const Icon(
                      Icons.info_outline_rounded,
                      size: 14,
                      color: _anabolicColor,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        copy.learnMoreTitle,
                        style: const TextStyle(
                          color: _anabolicColor,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                children: <Widget>[
                  Text(
                    copy.learnMoreBody,
                    style: const TextStyle(
                      color: _textMuted,
                      fontSize: 11,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _MetricBarRow extends StatelessWidget {
  const _MetricBarRow({
    required this.icon,
    required this.label,
    required this.rangeTag,
    required this.metric,
    required this.maxScale,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String rangeTag;
  final _MetricRange metric;
  final double maxScale;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final minFrac = (metric.min / maxScale).clamp(0.0, 1.0);
    final maxFrac = (metric.max / maxScale).clamp(0.0, 1.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.14),
                shape: BoxShape.circle,
                border: Border.all(color: color.withValues(alpha: 0.5)),
              ),
              child: Icon(icon, size: 12, color: color),
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                color: Color(0xFFE2E8F0),
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (metric.isRange) ...<Widget>[
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  rangeTag,
                  style: const TextStyle(
                    color: Color(0xFF94A3B8),
                    fontSize: 9.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
            const Spacer(),
            Text(
              metric.display,
              style: TextStyle(
                color: color,
                fontSize: 12.5,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: SizedBox(
            height: 8,
            width: double.infinity,
            child: CustomPaint(
              painter: _HatchedRangePainter(
                minFrac: minFrac,
                maxFrac: maxFrac,
                color: color,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _AromatizationBarRow extends StatelessWidget {
  const _AromatizationBarRow({required this.label, required this.spec});

  final String label;
  final _AromSpec spec;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: spec.color.withValues(alpha: 0.14),
                shape: BoxShape.circle,
                border: Border.all(color: spec.color.withValues(alpha: 0.5)),
              ),
              child: Icon(Icons.female_rounded, size: 12, color: spec.color),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  color: Color(0xFFE2E8F0),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Text(
              spec.badge,
              style: TextStyle(
                color: spec.color,
                fontSize: 12,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: SizedBox(
            height: 8,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: <Widget>[
                const ColoredBox(color: Color(0xFF1E293B)),
                if (spec.fill > 0)
                  FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: spec.fill.clamp(0.0, 1.0),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: <Color>[
                            spec.color.withValues(alpha: 0.45),
                            spec.color,
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          spec.desc,
          style: const TextStyle(
            color: Color(0xFF94A3B8),
            fontSize: 10.5,
            height: 1.3,
          ),
        ),
      ],
    );
  }
}

class _HatchedRangePainter extends CustomPainter {
  const _HatchedRangePainter({
    required this.minFrac,
    required this.maxFrac,
    required this.color,
  });

  final double minFrac;
  final double maxFrac;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final trackPaint = Paint()..color = const Color(0xFF1E293B);
    canvas.drawRect(Offset.zero & size, trackPaint);

    final solidW = size.width * minFrac;
    final rangeW = size.width * maxFrac;

    if (solidW > 0) {
      final solidRect = Rect.fromLTWH(0, 0, solidW, size.height);
      final solidPaint = Paint()
        ..shader = LinearGradient(
          colors: <Color>[color.withValues(alpha: 0.45), color],
        ).createShader(solidRect);
      canvas.drawRect(solidRect, solidPaint);
    }

    if (rangeW > solidW) {
      final hatchedRect = Rect.fromLTRB(solidW, 0, rangeW, size.height);
      canvas.save();
      canvas.clipRect(hatchedRect);
      canvas.drawRect(
        hatchedRect,
        Paint()..color = color.withValues(alpha: 0.2),
      );
      final stripePaint = Paint()
        ..color = color.withValues(alpha: 0.78)
        ..strokeWidth = 2;
      for (double x = solidW - size.height; x < rangeW + size.height; x += 6) {
        canvas.drawLine(
          Offset(x, size.height),
          Offset(x + size.height, 0),
          stripePaint,
        );
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _HatchedRangePainter oldDelegate) =>
      oldDelegate.minFrac != minFrac ||
      oldDelegate.maxFrac != maxFrac ||
      oldDelegate.color != color;
}

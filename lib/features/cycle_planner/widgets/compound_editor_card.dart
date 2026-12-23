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
    final compound = catalog.compoundById(item.compoundId);

    // Agrupa por categoria preservando a ordem do catálogo.
    final grouped = <String, List<Compound>>{};
    for (final c in catalog.compounds) {
      grouped.putIfAbsent(c.category, () => <Compound>[]).add(c);
    }
    final items = <DropdownMenuItem<String>>[];
    final selectedBuilders = <Widget>[];
    grouped.forEach((category, list) {
      items.add(DropdownMenuItem<String>(
        enabled: false,
        value: '$_headerPrefix$category',
        child: Text(
          categoryLabel(category),
          style: text.labelLarge?.copyWith(color: scheme.primary),
        ),
      ));
      selectedBuilders.add(const SizedBox.shrink());
      for (final c in list) {
        items.add(DropdownMenuItem<String>(
          value: c.id,
          child: Text(c.name, overflow: TextOverflow.ellipsis),
        ));
        selectedBuilders.add(Text(c.name, overflow: TextOverflow.ellipsis));
      }
    });

    final viaLabel = compound.isIm ? route.code : compound.via;
    final effHalfLife = compound.multiEsters.isNotEmpty
        ? compound.multiEsters
            .map((e) => e.halfLifeDays)
            .reduce((a, b) => a > b ? a : b)
        : compound.halfLifeDays;
    final halfLife = compound.isIm && route == InjectionRoute.sc
        ? effHalfLife * subqHalfLifeMultiplier
        : effHalfLife;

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
                        label: Text(
                          '${tr.compounds.itemTitle(index: index + 1)} • $viaLabel • '
                          '${tr.compounds.halfLife(days: CycleFormat.number(halfLife))}',
                          style: text.labelSmall,
                        ),
                      ),
                      Chip(
                        visualDensity: VisualDensity.compact,
                        label: Text(
                          tr.compounds.ratio(ratio: compound.anabolicAndrogenic),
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
              key: ValueKey<String>('${item.uiKey}-compound-${item.compoundId}'),
              initialValue: item.compoundId,
              isExpanded: true,
              items: items,
              selectedItemBuilder: (_) => selectedBuilders,
              decoration: InputDecoration(
                labelText: tr.compounds.substance,
                border: const OutlineInputBorder(),
              ),
              onChanged: (value) {
                if (value == null || value.startsWith(_headerPrefix)) return;
                onCompoundChanged(value);
              },
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              key: ValueKey<String>('${item.uiKey}-freq-${item.frequencyId}'),
              initialValue: item.frequencyId,
              isExpanded: true,
              items: <DropdownMenuItem<String>>[
                for (final f in catalog.frequencies)
                  DropdownMenuItem<String>(
                    value: f.id,
                    child: Text(frequencyLabel(f), overflow: TextOverflow.ellipsis),
                  ),
              ],
              decoration: InputDecoration(
                labelText: tr.compounds.frequency,
                border: const OutlineInputBorder(),
              ),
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
                    key: ValueKey<String>('${item.uiKey}-dose-${item.compoundId}'),
                    initialValue: CycleFormat.number(item.doseMg),
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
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
                      if (v != null && v > 0) onChanged(item.copyWith(doseMg: v));
                    },
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 2,
                  child: TextFormField(
                    key: ValueKey<String>('${item.uiKey}-start'),
                    initialValue: item.startWeek.toString(),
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
                      return (v == null || v < 1) ? tr.validation.integer : null;
                    },
                    onChanged: (value) {
                      final v = int.tryParse(value);
                      if (v != null && v >= 1) {
                        onChanged(item.copyWith(startWeek: v));
                      }
                    },
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 2,
                  child: TextFormField(
                    key: ValueKey<String>('${item.uiKey}-end'),
                    initialValue: item.endWeek.toString(),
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
                      if (v == null || v < 1) return tr.validation.integer;
                      if (v < item.startWeek) return tr.validation.endBeforeStart;
                      return null;
                    },
                    onChanged: (value) {
                      final v = int.tryParse(value);
                      if (v != null && v >= 1) {
                        onChanged(item.copyWith(endWeek: v));
                      }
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
          ],
        ),
      ),
    );
  }
}

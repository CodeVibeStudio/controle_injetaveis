import 'package:flutter/material.dart';

import 'package:controle_injetaveis/i18n/translations.g.dart';

import '../controllers/cycle_planner_controller.dart';
import '../l10n/cycle_texts.dart';

class SuggestionsSection extends StatelessWidget {
  const SuggestionsSection({super.key, required this.controller});

  final CyclePlannerController controller;

  @override
  Widget build(BuildContext context) {
    final tr = t.cyclePlanner;
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final suggestions = controller.suggestions;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(tr.objectives.title, style: text.titleMedium),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: <Widget>[
                for (final id in objectiveIds)
                  ChoiceChip(
                    label: Text(objectiveLabel(id)),
                    selected: controller.objectiveId == id,
                    onSelected: (_) => controller.setObjective(id),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            if (controller.showsFemaleCruisingWarning)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: scheme.errorContainer,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Icon(Icons.block, size: 20, color: scheme.onErrorContainer),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        tr.objectives.noCruisingFemale,
                        style: text.bodySmall
                            ?.copyWith(color: scheme.onErrorContainer),
                      ),
                    ),
                  ],
                ),
              )
            else if (suggestions.isEmpty)
              Text(tr.objectives.noSuggestions,
                  style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant))
            else
              for (final s in suggestions)
                Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  color: scheme.surfaceContainerHighest,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Expanded(
                              child: Text(s.label, style: text.titleSmall),
                            ),
                            const SizedBox(width: 8),
                            Flexible(
                              child: Chip(
                                visualDensity: VisualDensity.compact,
                                label: Text(s.level,
                                    style: text.labelSmall,
                                    overflow: TextOverflow.ellipsis),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(s.summary,
                            style: text.bodySmall
                                ?.copyWith(color: scheme.onSurfaceVariant)),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () => controller.applySuggestion(s),
                            child: Text(tr.objectives.apply),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
          ],
        ),
      ),
    );
  }
}

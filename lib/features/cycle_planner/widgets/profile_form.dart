import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:controle_injetaveis/i18n/translations.g.dart';

import '../controllers/cycle_planner_controller.dart';
import '../l10n/cycle_format.dart';
import '../models/cycle_plan.dart';

class ProfileForm extends StatelessWidget {
  const ProfileForm({super.key, required this.controller});

  final CyclePlannerController controller;

  Future<void> _pickDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: controller.startDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) controller.setStartDate(picked);
  }

  @override
  Widget build(BuildContext context) {
    final tr = t.cyclePlanner;
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final isFemale = controller.sex == Sex.female;
    final isIm = controller.route == InjectionRoute.im;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(tr.profile.title, style: text.titleMedium),
            const SizedBox(height: 16),
            Text(tr.profile.sex, style: text.labelLarge),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: SegmentedButton<Sex>(
                showSelectedIcon: false,
                segments: <ButtonSegment<Sex>>[
                  ButtonSegment<Sex>(
                    value: Sex.male,
                    icon: const Icon(Icons.male),
                    label: Text(tr.profile.male),
                  ),
                  ButtonSegment<Sex>(
                    value: Sex.female,
                    icon: const Icon(Icons.female),
                    label: Text(tr.profile.female),
                  ),
                ],
                selected: <Sex>{controller.sex},
                onSelectionChanged: (s) => controller.setSex(s.first),
              ),
            ),
            const SizedBox(height: 16),
            Text(tr.profile.route, style: text.labelLarge),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: SegmentedButton<InjectionRoute>(
                showSelectedIcon: false,
                segments: <ButtonSegment<InjectionRoute>>[
                  ButtonSegment<InjectionRoute>(
                    value: InjectionRoute.im,
                    label: Text(
                      tr.profile.im,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  ButtonSegment<InjectionRoute>(
                    value: InjectionRoute.sc,
                    label: Text(
                      tr.profile.sc,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
                selected: <InjectionRoute>{controller.route},
                onSelectionChanged: (s) => controller.setRoute(s.first),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Expanded(
                  child: TextFormField(
                    key: ValueKey<String>(
                      'weight-${controller.weightRevision}',
                    ),
                    initialValue: CycleFormat.number(
                      controller.weightKg,
                      decimals: 1,
                    ),
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: <TextInputFormatter>[
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                    ],
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    decoration: InputDecoration(
                      labelText: tr.profile.weight,
                      border: const OutlineInputBorder(),
                    ),
                    validator: (value) {
                      final v = CycleFormat.parseDecimal(value ?? '');
                      if (v == null || v < 30 || v > 300) {
                        return tr.validation.weightRange;
                      }
                      return null;
                    },
                    onChanged: (value) {
                      final v = CycleFormat.parseDecimal(value);
                      if (v != null && v >= 30 && v <= 300) {
                        controller.setWeight(v);
                      }
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(4),
                    onTap: () => _pickDate(context),
                    child: InputDecorator(
                      decoration: InputDecoration(
                        labelText: tr.profile.startDate,
                        border: const OutlineInputBorder(),
                        suffixIcon: const Icon(Icons.calendar_today, size: 18),
                      ),
                      child: Text(CycleFormat.date(controller.startDate)),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _Banner(
              color: scheme.secondaryContainer,
              textColor: scheme.onSecondaryContainer,
              icon: Icons.vaccines_outlined,
              message: isIm ? tr.routeInfo.im : tr.routeInfo.sc,
            ),
            if (isFemale) ...<Widget>[
              const SizedBox(height: 12),
              _Banner(
                color: scheme.tertiaryContainer,
                textColor: scheme.onTertiaryContainer,
                icon: Icons.health_and_safety_outlined,
                title: tr.femaleGuideline.title,
                message: tr.femaleGuideline.body,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Banner extends StatelessWidget {
  const _Banner({
    required this.color,
    required this.textColor,
    required this.icon,
    required this.message,
    this.title,
  });

  final Color color;
  final Color textColor;
  final IconData icon;
  final String message;
  final String? title;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(icon, size: 20, color: textColor),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                if (title != null)
                  Text(
                    title!,
                    style: text.labelLarge?.copyWith(color: textColor),
                  ),
                Text(
                  message,
                  style: text.bodySmall?.copyWith(color: textColor),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

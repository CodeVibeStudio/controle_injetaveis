import 'package:flutter/material.dart';

import 'package:controle_injetaveis/i18n/translations.g.dart';

import '../l10n/cycle_format.dart';
import '../l10n/cycle_texts.dart';
import '../models/cycle_plan.dart';
import '../repositories/cycle_plan_repository.dart';

/// Lista os planos salvos. Ao tocar em um plano, faz `pop` devolvendo-o.
class PlanListScreen extends StatefulWidget {
  const PlanListScreen({super.key, required this.repository});

  final CyclePlanRepository repository;

  @override
  State<PlanListScreen> createState() => _PlanListScreenState();
}

class _PlanListScreenState extends State<PlanListScreen> {
  late Future<List<CyclePlan>> _future = widget.repository.list();

  void _reload() {
    setState(() {
      _future = widget.repository.list();
    });
  }

  Future<void> _delete(CyclePlan plan) async {
    final tr = t.cyclePlanner;
    final name = plan.name.isEmpty ? tr.plans.untitled : plan.name;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(tr.dialogs.deleteTitle),
        content: Text(tr.dialogs.deleteMessage(name: name)),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(tr.actions.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(tr.actions.delete),
          ),
        ],
      ),
    );
    if (confirmed != true || plan.id == null) return;

    try {
      await widget.repository.delete(plan.id!);
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(tr.plans.deleted)));
      _reload();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(repositoryErrorText(e))));
    }
  }

  @override
  Widget build(BuildContext context) {
    final tr = t.cyclePlanner;
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(tr.plans.title)),
      body: FutureBuilder<List<CyclePlan>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(repositoryErrorText(snapshot.error!),
                        textAlign: TextAlign.center),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      onPressed: _reload,
                      child: Text(tr.actions.retry),
                    ),
                  ],
                ),
              ),
            );
          }
          final plans = snapshot.data ?? const <CyclePlan>[];
          if (plans.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(tr.plans.empty,
                    textAlign: TextAlign.center,
                    style: text.bodyLarge
                        ?.copyWith(color: scheme.onSurfaceVariant)),
              ),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: plans.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final plan = plans[index];
              return Card(
                child: ListTile(
                  title: Text(
                    plan.name.isEmpty ? tr.plans.untitled : plan.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                    '${sexLabel(plan.sex)} • ${routeLabel(plan.route)} • '
                    '${CycleFormat.date(plan.startDate)} • '
                    '${tr.plans.itemsCount(count: plan.items.length)}',
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    tooltip: tr.actions.delete,
                    onPressed: () => _delete(plan),
                  ),
                  onTap: () => Navigator.of(context).pop(plan),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';

import 'package:controle_injetaveis/i18n/translations.g.dart';
import 'package:controle_injetaveis/services/subscription_service.dart';
import 'package:controle_injetaveis/widgets/soft_paywall_modal.dart';

import '../controllers/cycle_planner_controller.dart';
import '../l10n/cycle_texts.dart';
import '../models/catalog.dart';
import '../models/cycle_plan.dart';
import '../repositories/catalog_loader.dart';
import '../repositories/cycle_plan_repository.dart';
import '../widgets/compound_editor_card.dart';
import '../widgets/profile_form.dart';
import '../widgets/results_view.dart';
import '../widgets/suggestions_section.dart';
import 'plan_list_screen.dart';

class CyclePlannerScreen extends StatefulWidget {
  const CyclePlannerScreen({super.key, this.repository});

  /// Opcional (útil em testes). Padrão: `Supabase.instance.client`.
  final CyclePlanRepository? repository;

  @override
  State<CyclePlannerScreen> createState() => _CyclePlannerScreenState();
}

class _CyclePlannerScreenState extends State<CyclePlannerScreen> {
  late Future<Catalog> _catalogFuture = CatalogLoader.load();
  CyclePlannerController? _controller;
  CyclePlanRepository? _repository;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final GlobalKey _resultsKey = GlobalKey();

  CyclePlanRepository get _repo =>
      _repository ??= widget.repository ?? CyclePlanRepository();

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  void _snack(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<bool> _confirm({
    required String title,
    required String message,
  }) async {
    final tr = t.cyclePlanner;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(tr.actions.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(tr.actions.confirm),
          ),
        ],
      ),
    );
    return ok ?? false;
  }

  void _simulate(CyclePlannerController c) {
    final tr = t.cyclePlanner;
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) {
      _snack(tr.validation.fixErrors);
      return;
    }
    final outcome = c.simulate();
    if (outcome == SimulateOutcome.noValidItems) {
      _snack(tr.validation.noValidItems);
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final ctx = _resultsKey.currentContext;
      if (ctx != null) {
        Scrollable.ensureVisible(
          ctx,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _clear(CyclePlannerController c) async {
    final tr = t.cyclePlanner;
    final ok = await _confirm(
      title: tr.dialogs.clearTitle,
      message: tr.dialogs.clearMessage,
    );
    if (ok) c.clear();
  }

  Future<void> _save(CyclePlannerController c) async {
    final tr = t.cyclePlanner;
    if (!SubscriptionService.instance.isPro) {
      await showSoftPaywallModal(
        context,
        title: t.pro.features.simulator,
        description: t.pro.subtitle,
        icon: Icons.save_outlined,
      );
      return;
    }
    if (!(_formKey.currentState?.validate() ?? false)) {
      _snack(tr.validation.fixErrors);
      return;
    }
    final name = await showDialog<String>(
      context: context,
      builder: (ctx) => _SavePlanDialog(initialName: c.planName),
    );
    if (name == null) return;
    try {
      await c.save(name);
      if (!mounted) return;
      _snack(tr.plans.saved);
    } catch (e) {
      if (!mounted) return;
      _snack(repositoryErrorText(e));
    }
  }

  Future<void> _openPlans(CyclePlannerController c) async {
    final tr = t.cyclePlanner;
    if (!SubscriptionService.instance.isPro) {
      await showSoftPaywallModal(
        context,
        title: t.pro.features.simulator,
        description: t.pro.subtitle,
        icon: Icons.folder_open_rounded,
      );
      return;
    }
    final picked = await Navigator.of(context).push<CyclePlan>(
      MaterialPageRoute<CyclePlan>(
        builder: (_) => PlanListScreen(repository: _repo),
      ),
    );
    if (picked == null || !mounted) return;
    c.loadPlan(picked);
    _snack(tr.plans.loaded);
  }

  @override
  Widget build(BuildContext context) {
    final tr = t.cyclePlanner;

    return FutureBuilder<Catalog>(
      future: _catalogFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return Scaffold(
            appBar: AppBar(title: Text(tr.title)),
            body: const Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasError || !snapshot.hasData) {
          return Scaffold(
            appBar: AppBar(title: Text(tr.title)),
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(tr.errors.loadCatalog, textAlign: TextAlign.center),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      onPressed: () => setState(() {
                        _catalogFuture = CatalogLoader.load();
                      }),
                      child: Text(tr.actions.retry),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        final controller = _controller ??= CyclePlannerController(
          catalog: snapshot.data!,
          repository: _repo,
        );

        return ListenableBuilder(
          listenable: controller,
          builder: (context, _) => _buildBody(context, controller),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, CyclePlannerController c) {
    final tr = t.cyclePlanner;
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(tr.title),
        actions: <Widget>[
          ListenableBuilder(
            listenable: SubscriptionService.instance,
            builder: (context, _) {
              final isPro = SubscriptionService.instance.isPro;
              return IconButton(
                tooltip: tr.actions.savedPlans,
                icon: Icon(isPro ? Icons.folder_open : Icons.lock_outline),
                onPressed: c.isBusy ? null : () => _openPlans(c),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Text(
                  tr.subtitle,
                  style: text.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 16),
                ProfileForm(controller: c),
                const SizedBox(height: 12),
                SuggestionsSection(controller: c),
                const SizedBox(height: 12),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        Text(
                          tr.compounds.title(count: c.items.length),
                          style: text.titleMedium,
                        ),
                        const SizedBox(height: 12),
                        for (var i = 0; i < c.items.length; i++)
                          CompoundEditorCard(
                            key: ValueKey<String>(c.items[i].uiKey),
                            index: i,
                            item: c.items[i],
                            catalog: c.catalog,
                            route: c.route,
                            canRemove: c.items.length > 1,
                            onChanged: c.updateItem,
                            onCompoundChanged: (id) =>
                                c.changeCompound(c.items[i].uiKey, id),
                            onRemove: () => c.removeItem(c.items[i].uiKey),
                          ),
                        OutlinedButton.icon(
                          onPressed: c.addItem,
                          icon: const Icon(Icons.add),
                          label: Text(tr.compounds.add),
                        ),
                        const SizedBox(height: 12),
                        FilledButton.icon(
                          onPressed: () => _simulate(c),
                          icon: const Icon(Icons.calculate_outlined),
                          label: Text(tr.actions.simulate),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: <Widget>[
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () => _clear(c),
                                icon: const Icon(Icons.delete_sweep_outlined),
                                label: Text(tr.actions.clear),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: ListenableBuilder(
                                listenable: SubscriptionService.instance,
                                builder: (context, _) {
                                  final isPro =
                                      SubscriptionService.instance.isPro;
                                  return OutlinedButton.icon(
                                    onPressed: c.isBusy ? null : () => _save(c),
                                    icon: c.isBusy
                                        ? const SizedBox(
                                            width: 16,
                                            height: 16,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                            ),
                                          )
                                        : Icon(
                                            isPro
                                                ? Icons.save_outlined
                                                : Icons.lock_outline,
                                          ),
                                    label: Text(tr.actions.save),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                KeyedSubtree(
                  key: _resultsKey,
                  child: ResultsView(controller: c),
                ),
                const SizedBox(height: 16),
                Text(
                  tr.educationalNotice,
                  textAlign: TextAlign.center,
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SavePlanDialog extends StatefulWidget {
  const _SavePlanDialog({required this.initialName});

  final String initialName;

  @override
  State<_SavePlanDialog> createState() => _SavePlanDialogState();
}

class _SavePlanDialogState extends State<_SavePlanDialog> {
  late final TextEditingController _nameController = TextEditingController(
    text: widget.initialName,
  );

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tr = t.cyclePlanner;
    return AlertDialog(
      title: Text(tr.dialogs.saveTitle),
      content: TextField(
        controller: _nameController,
        autofocus: true,
        textCapitalization: TextCapitalization.sentences,
        decoration: InputDecoration(
          labelText: tr.dialogs.planName,
          border: const OutlineInputBorder(),
        ),
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(tr.actions.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_nameController.text),
          child: Text(tr.actions.save),
        ),
      ],
    );
  }
}

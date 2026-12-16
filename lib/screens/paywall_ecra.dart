// Arquivo: lib/screens/paywall_ecra.dart

import 'package:flutter/material.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

import '../i18n/translations.g.dart';
import '../services/subscription_service.dart';

class PaywallEcra extends StatefulWidget {
  const PaywallEcra({super.key});

  @override
  State<PaywallEcra> createState() => _PaywallEcraState();
}

class _PaywallEcraState extends State<PaywallEcra> {
  List<Package> _packages = [];
  Package? _selectedPackage;
  bool _isLoading = true;
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    _loadOfferings();
  }

  Future<void> _loadOfferings() async {
    setState(() => _isLoading = true);
    final packages = await SubscriptionService.instance
        .fetchAvailablePackages();

    // Ordena: Anual -> Mensal -> Vitalício
    packages.sort((a, b) => _packagePriority(a).compareTo(_packagePriority(b)));

    Package? defaultPkg;
    for (final p in packages) {
      if (p.packageType == PackageType.annual) {
        defaultPkg = p;
        break;
      }
    }
    defaultPkg ??= packages.isNotEmpty ? packages.first : null;

    if (mounted) {
      setState(() {
        _packages = packages;
        _selectedPackage = defaultPkg;
        _isLoading = false;
      });
    }
  }

  int _packagePriority(Package p) {
    switch (p.packageType) {
      case PackageType.annual:
        return 0;
      case PackageType.monthly:
        return 1;
      case PackageType.lifetime:
        return 2;
      default:
        return 3;
    }
  }

  Future<void> _handlePurchase() async {
    final pkg = _selectedPackage;
    if (pkg == null || _isProcessing) return;

    setState(() => _isProcessing = true);
    final success = await SubscriptionService.instance.purchasePackage(pkg);
    if (!mounted) return;

    setState(() => _isProcessing = false);
    if (success) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(t.pro.purchaseSuccess)));
      Navigator.of(context).pop(true);
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(t.pro.purchaseError)));
    }
  }

  Future<void> _handleRestore() async {
    if (_isProcessing) return;
    setState(() => _isProcessing = true);
    final restored = await SubscriptionService.instance.restorePurchases();
    if (!mounted) return;

    setState(() => _isProcessing = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(restored ? t.pro.restoredSuccess : t.pro.restoredEmpty),
      ),
    );
    if (restored) {
      Navigator.of(context).pop(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final isAnnualSelected =
        _selectedPackage?.packageType == PackageType.annual;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(false),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(Icons.workspace_premium_rounded, size: 54, color: primary),
              const SizedBox(height: 12),
              Text(
                t.pro.title,
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                t.pro.subtitle,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.textTheme.bodyMedium?.color?.withValues(
                    alpha: 0.75,
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Lista de benefícios PRO
              _buildFeatureRow(
                Icons.medication_outlined,
                t.pro.features.unlimitedMeds,
              ),
              _buildFeatureRow(
                Icons.biotech_outlined,
                t.pro.features.labEngine,
              ),
              _buildFeatureRow(
                Icons.show_chart_rounded,
                t.pro.features.clinicalEvolution,
              ),
              _buildFeatureRow(
                Icons.timeline_rounded,
                t.pro.features.simulator,
              ),
              _buildFeatureRow(
                Icons.auto_awesome_outlined,
                t.pro.features.aiAssistant,
              ),
              _buildFeatureRow(
                Icons.monitor_heart_outlined,
                t.pro.features.bloodPressure,
              ),

              const SizedBox(height: 24),

              // Cards de Planos
              if (_isLoading)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Column(
                    children: [
                      const CircularProgressIndicator(),
                      const SizedBox(height: 12),
                      Text(t.pro.loadingPlans),
                    ],
                  ),
                )
              else if (_packages.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: Text(
                    t.pro.plansUnavailable,
                    textAlign: TextAlign.center,
                  ),
                )
              else
                ..._packages.map((pkg) => _buildPackageCard(pkg, theme)),

              const SizedBox(height: 20),

              // Botão CTA Principal
              SizedBox(
                height: 52,
                child: ElevatedButton(
                  onPressed: (_selectedPackage == null || _isProcessing)
                      ? null
                      : _handlePurchase,
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: _isProcessing
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(strokeWidth: 2.5),
                        )
                      : Text(
                          isAnnualSelected
                              ? t.pro.ctaStartTrial
                              : t.pro.ctaSubscribe,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                ),
              ),

              const SizedBox(height: 12),

              // Restaurar Compras
              TextButton(
                onPressed: _isProcessing ? null : _handleRestore,
                child: Text(t.pro.restorePurchases),
              ),

              const SizedBox(height: 8),

              // Aviso legal obrigatório Google Play
              Text(
                t.pro.legalNotice,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontSize: 11,
                  color: theme.textTheme.bodySmall?.color?.withValues(
                    alpha: 0.6,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 22, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPackageCard(Package pkg, ThemeData theme) {
    final isSelected = _selectedPackage?.identifier == pkg.identifier;
    final isAnnual = pkg.packageType == PackageType.annual;
    final primary = theme.colorScheme.primary;

    String title;
    String periodLabel;
    switch (pkg.packageType) {
      case PackageType.annual:
        title = t.pro.planAnnual;
        periodLabel = t.pro.perYear;
        break;
      case PackageType.monthly:
        title = t.pro.planMonthly;
        periodLabel = t.pro.perMonth;
        break;
      case PackageType.lifetime:
        title = t.pro.planLifetime;
        periodLabel = t.pro.oneTime;
        break;
      default:
        title = pkg.storeProduct.title;
        periodLabel = '';
    }

    return GestureDetector(
      onTap: () => setState(() => _selectedPackage = pkg),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? primary : theme.dividerColor,
            width: isSelected ? 2 : 1,
          ),
          color: isSelected ? primary.withValues(alpha: 0.08) : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isAnnual)
              Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: primary,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '${t.pro.badgeBestValue} • ${t.pro.trialBadge}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      pkg.storeProduct.priceString,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: primary,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(periodLabel, style: theme.textTheme.bodySmall),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// Arquivo: lib/services/subscription_service.dart

import 'package:flutter/foundation.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SubscriptionService extends ChangeNotifier {
  SubscriptionService._internal();
  static final SubscriptionService instance = SubscriptionService._internal();

  // ⚠️ Substitua pela Public API Key do Android gerada no RevenueCat (começa com goog_)
  static const String _rcAndroidApiKey = 'goog_JRiHCZTIfuTMMTPdffyvVuJmotK';
  static const String entitlementId = 'controle_de_injetáveis_pro';

  // Limites de negócio (Regra Aprovada)
  static const int freeMaxActiveMeds = 2;
  static const int freeMaxClinicalRecords = 3;
  static const int freeAiMessagesLimit = 3;
  static const int proAiMessagesLimit = 150;

  bool _isInitialized = false;
  bool _isProRevenueCat = false;
  bool _isProSupabase = false;
  bool _isEarlyAdopter = false;
  String _planType = 'free';
  DateTime? _expiresAt;
  DateTime? _earlyAdopterUntil;
  int _aiMessagesUsed = 0;

  // Getters públicos
  bool get isPro => _isProRevenueCat || _isProSupabase || isEarlyAdopterActive;
  bool get isEarlyAdopterActive =>
      _isEarlyAdopter &&
      _earlyAdopterUntil != null &&
      _earlyAdopterUntil!.isAfter(DateTime.now().toUtc());
  String get planType => _planType;
  DateTime? get expiresAt => _expiresAt;
  DateTime? get earlyAdopterUntil => _earlyAdopterUntil;
  int get aiMessagesUsed => _aiMessagesUsed;
  int get aiMessagesLimit => isPro ? proAiMessagesLimit : freeAiMessagesLimit;
  bool get canUseAi => _aiMessagesUsed < aiMessagesLimit;

  /// Inicializa o SDK do RevenueCat (chamar 1 vez no main.dart após WidgetsFlutterBinding)
  Future<void> init() async {
    if (_isInitialized) return;
    try {
      if (kDebugMode) {
        await Purchases.setLogLevel(LogLevel.debug);
      }
      if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
        final config = PurchasesConfiguration(_rcAndroidApiKey);
        await Purchases.configure(config);
      }

      // Escuta atualizações em tempo real do RevenueCat
      Purchases.addCustomerInfoUpdateListener((customerInfo) {
        _applyCustomerInfo(customerInfo);
      });

      _isInitialized = true;
    } catch (e) {
      debugPrint('[SubscriptionService] Erro ao inicializar RevenueCat: $e');
    }
  }

  /// Sincroniza usuário autenticado do Supabase com o RevenueCat e carrega status do banco
  Future<void> syncUser(String? userId) async {
    if (userId == null || userId.isEmpty) {
      await _resetToFree();
      return;
    }

    // 1. Vincula no RevenueCat
    if (_isInitialized) {
      try {
        final loginResult = await Purchases.logIn(userId);
        _applyCustomerInfo(loginResult.customerInfo);
      } catch (e) {
        debugPrint('[SubscriptionService] Erro no logIn RevenueCat: $e');
      }
    }

    // 2. Consulta tabela user_subscriptions no Supabase (Early Adopter + Cota IA)
    await refreshFromSupabase(userId);
  }

  /// Atualiza dados vindos do Supabase (chamar após usar IA ou ao abrir o Perfil)
  Future<void> refreshFromSupabase(String userId) async {
    try {
      final data = await Supabase.instance.client
          .from('user_subscriptions')
          .select()
          .eq('user_id', userId)
          .maybeSingle();

      if (data != null) {
        final now = DateTime.now().toUtc();
        final dbExpiresAt = data['expires_at'] != null
            ? DateTime.tryParse(data['expires_at'].toString())?.toUtc()
            : null;
        final dbEarlyUntil = data['early_adopter_until'] != null
            ? DateTime.tryParse(data['early_adopter_until'].toString())?.toUtc()
            : null;

        _planType = (data['plan_type'] ?? 'free').toString();
        _earlyAdopterUntil = dbEarlyUntil;
        _isEarlyAdopter =
            _planType == 'early_adopter' &&
            dbEarlyUntil != null &&
            dbEarlyUntil.isAfter(now);

        final bool dbIsPro = data['is_pro'] == true;
        final bool notExpired = dbExpiresAt == null || dbExpiresAt.isAfter(now);
        _isProSupabase = dbIsPro && notExpired;

        if (!_isProRevenueCat && dbExpiresAt != null) {
          _expiresAt = dbExpiresAt;
        }

        _aiMessagesUsed = (data['ai_messages_used'] as num?)?.toInt() ?? 0;
        notifyListeners();
      }
    } catch (e) {
      debugPrint('[SubscriptionService] Erro ao ler user_subscriptions: $e');
    }
  }

  /// Busca os pacotes configurados na Offering 'default' do RevenueCat
  Future<List<Package>> fetchAvailablePackages() async {
    if (!_isInitialized) return [];
    try {
      final offerings = await Purchases.getOfferings();
      return offerings.current?.availablePackages ?? [];
    } catch (e) {
      debugPrint('[SubscriptionService] Erro ao buscar ofertas: $e');
      return [];
    }
  }

  /// Executa a compra de um pacote (Mensal, Anual ou Vitalício)
  Future<bool> purchasePackage(Package package) async {
    if (!_isInitialized) return false;
    try {
      final result = await Purchases.purchase(PurchaseParams.package(package));
      _applyCustomerInfo(result.customerInfo);
      return isPro;
    } catch (e) {
      debugPrint('[SubscriptionService] Compra cancelada ou falhou: $e');
      return false;
    }
  }

  /// Restaura compras anteriores na conta Google Play (obrigatório pelas políticas da loja)
  Future<bool> restorePurchases() async {
    if (!_isInitialized) return false;
    try {
      final customerInfo = await Purchases.restorePurchases();
      _applyCustomerInfo(customerInfo);
      return isPro;
    } catch (e) {
      debugPrint('[SubscriptionService] Erro ao restaurar compras: $e');
      return false;
    }
  }

  /// Limpa sessão no logout do usuário
  Future<void> logout() async {
    if (_isInitialized) {
      try {
        final isAnonymous = await Purchases.isAnonymous;
        if (!isAnonymous) {
          await Purchases.logOut();
        }
      } catch (e) {
        debugPrint('[SubscriptionService] Erro no logOut RevenueCat: $e');
      }
    }
    await _resetToFree();
  }

  void _applyCustomerInfo(CustomerInfo info) {
    final entitlement = info.entitlements.all[entitlementId];
    final active = entitlement?.isActive ?? false;
    _isProRevenueCat = active;

    if (active && entitlement != null) {
      if (entitlement.expirationDate != null) {
        _expiresAt = DateTime.tryParse(entitlement.expirationDate!)?.toUtc();
      } else {
        _expiresAt = null; // Vitalício
      }

      final productId = entitlement.productIdentifier;
      if (productId.contains('lifetime')) {
        _planType = 'lifetime';
      } else if (productId.contains('annual')) {
        _planType = 'annual';
      } else if (productId.contains('monthly')) {
        _planType = 'monthly';
      }
    }
    notifyListeners();
  }

  Future<void> _resetToFree() async {
    _isProRevenueCat = false;
    _isProSupabase = false;
    _isEarlyAdopter = false;
    _planType = 'free';
    _expiresAt = null;
    _earlyAdopterUntil = null;
    _aiMessagesUsed = 0;
    notifyListeners();
  }
}

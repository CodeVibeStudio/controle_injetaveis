import 'package:flutter/foundation.dart';

import '../models/catalog.dart';
import '../models/cycle_plan.dart';
import '../models/simulation_result.dart';
import '../repositories/cycle_plan_repository.dart';
import '../services/cycle_simulator.dart';

enum SimulateOutcome { ok, noValidItems }

/// Estado da tela do planejador. Não depende de BuildContext.
class CyclePlannerController extends ChangeNotifier {
  CyclePlannerController({
    required this.catalog,
    CyclePlanRepository? repository,
  }) : _repository = repository {
    _items = <CycleItem>[];
  }

  final Catalog catalog;
  final CyclePlanRepository? _repository;

  Sex _sex = Sex.male;
  InjectionRoute _route = InjectionRoute.im;
  double _weightKg = 80;
  DateTime _startDate = _today();
  int _sensitivityPct = 0;
  String _objectiveId = 'trt';
  late List<CycleItem> _items;
  SimulationResult? _result;
  bool _stale = false;
  bool _busy = false;
  String? _planId;
  String _planName = '';
  int _weightRevision = 0;

  Sex get sex => _sex;
  InjectionRoute get route => _route;
  double get weightKg => _weightKg;
  DateTime get startDate => _startDate;
  int get sensitivityPct => _sensitivityPct;
  String get objectiveId => _objectiveId;
  List<CycleItem> get items => List<CycleItem>.unmodifiable(_items);
  SimulationResult? get result => _result;

  /// Há resultado, mas os parâmetros mudaram depois do último cálculo.
  bool get isStale => _stale;
  bool get isBusy => _busy;
  String? get planId => _planId;
  String get planName => _planName;

  /// Incrementa quando o peso é alterado por código (troca de sexo, carregar
  /// plano), para a UI recriar o campo de texto.
  int get weightRevision => _weightRevision;

  bool get hasRepository => _repository != null;

  static DateTime _today() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  CycleItem _newItem({String? compoundId}) {
    final id =
        compoundId ??
        (catalog.hasCompound('test-cipionato')
            ? 'test-cipionato'
            : catalog.compounds.first.id);
    final compound = catalog.compoundById(id);
    return CycleItem(
      compoundId: compound.id,
      doseMg: compound.suggestedDoseMg,
      frequencyId: compound.suggestedFrequencyId,
      startWeek: 1,
      endWeek: 12,
    );
  }

  CyclePlan toPlan() {
    return CyclePlan(
      id: _planId,
      name: _planName,
      sex: _sex,
      route: _route,
      weightKg: _weightKg,
      startDate: _startDate,
      sensitivityPct: _sensitivityPct,
      items: List<CycleItem>.of(_items),
    );
  }

  void _markStale() {
    if (_result != null) _stale = true;
  }

  // -- Perfil ---------------------------------------------------------------

  void setSex(Sex value) {
    if (value == _sex) return;
    if (_weightKg == _sex.defaultWeightKg) {
      _weightKg = value.defaultWeightKg;
      _weightRevision++;
    }
    _sex = value;
    _markStale();
    notifyListeners();
  }

  void setRoute(InjectionRoute value) {
    if (value == _route) return;
    _route = value;
    _markStale();
    notifyListeners();
  }

  void setWeight(double value) {
    _weightKg = value;
    _markStale();
    notifyListeners();
  }

  void setStartDate(DateTime value) {
    _startDate = DateTime(value.year, value.month, value.day);
    _markStale();
    notifyListeners();
  }

  /// A sensibilidade recalcula o resultado na hora (como no site).
  void setSensitivity(int value) {
    _sensitivityPct = value < -50 ? -50 : (value > 50 ? 50 : value);
    if (_result != null) {
      _result = simulateCycle(toPlan(), catalog);
    }
    notifyListeners();
  }

  // -- Objetivos e sugestões -----------------------------------------------

  void setObjective(String value) {
    if (value == _objectiveId) return;
    _objectiveId = value;
    notifyListeners();
  }

  List<SuggestedCycle> get suggestions =>
      catalog.suggestionsFor(_sex.catalogKey, _objectiveId);

  /// Mulheres não fazem Cruising / Blast & Cruise.
  bool get showsFemaleCruisingWarning =>
      _sex == Sex.female && _objectiveId == 'cruising';

  void applySuggestion(SuggestedCycle suggestion) {
    _route = InjectionRoute.fromCode(suggestion.suggestedRoute);
    _items = suggestion.items
        .map(
          (s) => CycleItem(
            compoundId: s.compoundId,
            doseMg: s.doseMg,
            frequencyId: s.frequencyId,
            startWeek: s.startWeek,
            endWeek: s.endWeek,
            frontload: s.frontload,
          ),
        )
        .toList();
    _result = null;
    _stale = false;
    notifyListeners();
  }

  // -- Itens do stack --------------------------------------------------------

  void addItem() {
    _items = <CycleItem>[..._items, _newItem()];
    _markStale();
    notifyListeners();
  }

  void removeItem(String uiKey) {
    if (_items.length <= 1) return;
    _items = _items.where((i) => i.uiKey != uiKey).toList();
    _markStale();
    notifyListeners();
  }

  /// Ao trocar a substância, dose e frequência recebem os valores sugeridos.
  void changeCompound(String uiKey, String compoundId) {
    final compound = catalog.compoundById(compoundId);
    _replaceItem(
      uiKey,
      (i) => i.copyWith(
        compoundId: compound.id,
        doseMg: compound.suggestedDoseMg,
        frequencyId: compound.suggestedFrequencyId,
      ),
    );
  }

  void updateItem(CycleItem updated) {
    _replaceItem(updated.uiKey, (_) => updated);
  }

  void _replaceItem(String uiKey, CycleItem Function(CycleItem) transform) {
    _items = _items
        .map((i) => i.uiKey == uiKey ? transform(i) : i)
        .toList(growable: false);
    _markStale();
    notifyListeners();
  }

  // -- Ações -----------------------------------------------------------------

  SimulateOutcome simulate() {
    final computed = simulateCycle(toPlan(), catalog);
    _result = computed;
    _stale = false;
    notifyListeners();
    return computed == null ? SimulateOutcome.noValidItems : SimulateOutcome.ok;
  }

  /// Volta ao estado inicial (a UI pede confirmação antes).
  void clear() {
    _sex = Sex.male;
    _route = InjectionRoute.im;
    _weightKg = _sex.defaultWeightKg;
    _weightRevision++;
    _startDate = _today();
    _sensitivityPct = 0;
    _objectiveId = 'trt';
    _items = <CycleItem>[_newItem()];
    _result = null;
    _stale = false;
    _planId = null;
    _planName = '';
    notifyListeners();
  }

  void loadPlan(CyclePlan plan) {
    _planId = plan.id;
    _planName = plan.name;
    _sex = plan.sex;
    _route = plan.route;
    _weightKg = plan.weightKg;
    _weightRevision++;
    _startDate = plan.startDate;
    _sensitivityPct = plan.sensitivityPct;
    _items = plan.items.isEmpty
        ? <CycleItem>[_newItem()]
        : List<CycleItem>.of(plan.items);
    _result = null;
    _stale = false;
    notifyListeners();
  }

  /// Salva (cria ou atualiza). Lança [CycleRepositoryException].
  Future<void> save(String name) async {
    final repo = _repository;
    if (repo == null) {
      throw const CycleRepositoryException(CycleRepositoryError.saveFailed);
    }
    _busy = true;
    notifyListeners();
    try {
      _planName = name.trim();
      final saved = await repo.save(toPlan());
      _planId = saved.id;
      _planName = saved.name;
      // Mantém as chaves de UI atuais; só guarda os ids do banco no plano.
    } finally {
      _busy = false;
      notifyListeners();
    }
  }
}

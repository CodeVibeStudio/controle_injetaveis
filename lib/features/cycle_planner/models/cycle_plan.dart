/// Modelos do planejamento (entrada do simulador e persistência Supabase).
/// Dart puro: sem dependência de Flutter.
library;

enum Sex {
  male('male'),
  female('female');

  const Sex(this.dbValue);
  final String dbValue;

  /// Chave usada no catálogo (suggestedCycles).
  String get catalogKey => this == Sex.male ? 'masculino' : 'feminino';

  double get defaultWeightKg => this == Sex.male ? 80 : 60;

  static Sex fromDb(String? value) => value == 'female' ? Sex.female : Sex.male;
}

enum InjectionRoute {
  im('im'),
  sc('sc');

  const InjectionRoute(this.dbValue);
  final String dbValue;

  String get code => this == InjectionRoute.im ? 'IM' : 'SC';

  static InjectionRoute fromDb(String? value) =>
      value == 'sc' ? InjectionRoute.sc : InjectionRoute.im;

  static InjectionRoute fromCode(String? value) =>
      value == 'SC' ? InjectionRoute.sc : InjectionRoute.im;
}

String _dateOnly(DateTime d) {
  final mm = d.month.toString().padLeft(2, '0');
  final dd = d.day.toString().padLeft(2, '0');
  return '${d.year.toString().padLeft(4, '0')}-$mm-$dd';
}

class CycleItem {
  CycleItem({
    this.id,
    String? uiKey,
    required this.compoundId,
    required this.doseMg,
    required this.frequencyId,
    required this.startWeek,
    required this.endWeek,
    this.frontload = false,
  }) : uiKey = uiKey ?? 'item-${_sequence++}';

  static int _sequence = 0;

  /// Id da linha no banco (nulo se ainda não salvo).
  final String? id;

  /// Chave estável apenas para a UI (não persistida).
  final String uiKey;
  final String compoundId;
  final double doseMg;
  final String frequencyId;
  final int startWeek;
  final int endWeek;
  final bool frontload;

  CycleItem copyWith({
    String? compoundId,
    double? doseMg,
    String? frequencyId,
    int? startWeek,
    int? endWeek,
    bool? frontload,
  }) {
    return CycleItem(
      id: id,
      uiKey: uiKey,
      compoundId: compoundId ?? this.compoundId,
      doseMg: doseMg ?? this.doseMg,
      frequencyId: frequencyId ?? this.frequencyId,
      startWeek: startWeek ?? this.startWeek,
      endWeek: endWeek ?? this.endWeek,
      frontload: frontload ?? this.frontload,
    );
  }

  /// Colunas de `planejamento_itens` (snake_case).
  Map<String, dynamic> toJson({
    required String planId,
    required String userId,
    required int order,
  }) {
    return <String, dynamic>{
      'planejamento_id': planId,
      'user_id': userId,
      'composto_id': compoundId,
      'dose_mg': doseMg,
      'frequencia': frequencyId,
      'semana_inicio': startWeek,
      'semana_fim': endWeek,
      'frontload': frontload,
      'ordem': order,
    };
  }

  factory CycleItem.fromJson(Map<String, dynamic> json) {
    return CycleItem(
      id: json['id'] as String?,
      compoundId: json['composto_id'] as String,
      doseMg: (json['dose_mg'] as num).toDouble(),
      frequencyId: json['frequencia'] as String,
      startWeek: (json['semana_inicio'] as num).toInt(),
      endWeek: (json['semana_fim'] as num).toInt(),
      frontload: json['frontload'] as bool? ?? false,
    );
  }
}

class CyclePlan {
  const CyclePlan({
    this.id,
    this.name = '',
    required this.sex,
    required this.route,
    required this.weightKg,
    required this.startDate,
    this.sensitivityPct = 0,
    required this.items,
    this.createdAt,
    this.updatedAt,
  });

  final String? id;
  final String name;
  final Sex sex;
  final InjectionRoute route;
  final double weightKg;
  final DateTime startDate;
  final int sensitivityPct;
  final List<CycleItem> items;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  CyclePlan copyWith({
    String? id,
    String? name,
    Sex? sex,
    InjectionRoute? route,
    double? weightKg,
    DateTime? startDate,
    int? sensitivityPct,
    List<CycleItem>? items,
  }) {
    return CyclePlan(
      id: id ?? this.id,
      name: name ?? this.name,
      sex: sex ?? this.sex,
      route: route ?? this.route,
      weightKg: weightKg ?? this.weightKg,
      startDate: startDate ?? this.startDate,
      sensitivityPct: sensitivityPct ?? this.sensitivityPct,
      items: items ?? this.items,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  /// Colunas de `planejamentos_ciclo` (snake_case).
  Map<String, dynamic> toJson({required String userId}) {
    return <String, dynamic>{
      if (id != null) 'id': id,
      'user_id': userId,
      'nome': name,
      'sexo': sex.dbValue,
      'via': route.dbValue,
      'peso_kg': weightKg,
      'data_inicio': _dateOnly(startDate),
      'sensibilidade_pct': sensitivityPct,
    };
  }

  /// [json] é uma linha de `planejamentos_ciclo`; os itens podem vir embutidos
  /// em `planejamento_itens` (select com relacionamento).
  factory CyclePlan.fromJson(Map<String, dynamic> json) {
    final rawItems = json['planejamento_itens'] as List<dynamic>? ?? const <dynamic>[];
    final items = rawItems
        .map((e) => e as Map<String, dynamic>)
        .toList()
      ..sort((a, b) =>
          ((a['ordem'] as num?) ?? 0).compareTo((b['ordem'] as num?) ?? 0));
    final date = DateTime.parse(json['data_inicio'] as String);
    return CyclePlan(
      id: json['id'] as String?,
      name: json['nome'] as String? ?? '',
      sex: Sex.fromDb(json['sexo'] as String?),
      route: InjectionRoute.fromDb(json['via'] as String?),
      weightKg: (json['peso_kg'] as num).toDouble(),
      startDate: DateTime(date.year, date.month, date.day),
      sensitivityPct: (json['sensibilidade_pct'] as num?)?.toInt() ?? 0,
      items: items.map(CycleItem.fromJson).toList(growable: false),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );
  }
}

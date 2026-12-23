/// Modelos do catálogo (assets/cycle_planner/compound_catalog.json).
/// Dart puro: sem dependência de Flutter.
library;

class Frequency {
  const Frequency({
    required this.id,
    required this.label,
    required this.intervalDays,
    required this.perWeek,
    this.weekDays,
  });

  final String id;
  final String label;
  final double intervalDays;
  final double perWeek;

  /// Dias fixos da semana (0 = segunda). Se nulo, usa [intervalDays].
  final List<double>? weekDays;

  factory Frequency.fromJson(Map<String, dynamic> json) {
    final days = json['weekDays'] as List<dynamic>?;
    return Frequency(
      id: json['id'] as String,
      label: json['label'] as String,
      intervalDays: (json['intervalDays'] as num).toDouble(),
      perWeek: (json['perWeek'] as num).toDouble(),
      weekDays: days?.map((e) => (e as num).toDouble()).toList(growable: false),
    );
  }
}

class MultiEster {
  const MultiEster({
    required this.fraction,
    required this.halfLifeDays,
    required this.ka,
    required this.esterWeight,
  });

  final double fraction;
  final double halfLifeDays;
  final double ka;
  final double esterWeight;

  factory MultiEster.fromJson(Map<String, dynamic> json) {
    return MultiEster(
      fraction: (json['fraction'] as num).toDouble(),
      halfLifeDays: (json['halfLifeDays'] as num).toDouble(),
      ka: (json['ka'] as num).toDouble(),
      esterWeight: (json['esterWeight'] as num).toDouble(),
    );
  }
}

class Compound {
  const Compound({
    required this.id,
    required this.name,
    required this.shortName,
    required this.category,
    required this.via,
    required this.halfLifeDays,
    required this.ka,
    required this.esterWeight,
    required this.is19Nor,
    required this.isTestosteroneBase,
    required this.isOral17aa,
    required this.suppressionFactor,
    required this.liverFactor,
    required this.aromatizationFactor,
    required this.anabolicAndrogenic,
    required this.suggestedDoseMg,
    required this.suggestedFrequencyId,
    required this.recommendedExams,
    required this.multiEsters,
  });

  final String id;
  final String name;
  final String shortName;
  final String category;

  /// 'IM', 'Oral' ou 'SubQ'.
  final String via;
  final double halfLifeDays;
  final double ka;
  final double esterWeight;
  final bool is19Nor;
  final bool isTestosteroneBase;
  final bool isOral17aa;
  final double suppressionFactor;
  final double liverFactor;
  final double aromatizationFactor;
  final String anabolicAndrogenic;
  final double suggestedDoseMg;
  final String suggestedFrequencyId;
  final List<String> recommendedExams;
  final List<MultiEster> multiEsters;

  double get effectiveKa => ka > 0 ? ka : 2.5;
  double get effectiveEsterWeight => esterWeight > 0 ? esterWeight : 1.0;
  bool get isIm => via == 'IM';
  bool get isOral => via == 'Oral';

  factory Compound.fromJson(Map<String, dynamic> json) {
    double num0(String key) => (json[key] as num?)?.toDouble() ?? 0;
    final esters = json['multiEsters'] as List<dynamic>? ?? const <dynamic>[];
    return Compound(
      id: json['id'] as String,
      name: json['nome'] as String,
      shortName: json['nomeCurto'] as String,
      category: json['categoria'] as String,
      via: json['via'] as String,
      halfLifeDays: num0('halfLifeDays'),
      ka: num0('ka'),
      esterWeight: num0('esterWeight'),
      is19Nor: json['is19Nor'] as bool? ?? false,
      isTestosteroneBase: json['isTestosteroneBase'] as bool? ?? false,
      isOral17aa: json['isOral17aa'] as bool? ?? false,
      suppressionFactor: num0('suppressionFactor'),
      liverFactor: num0('liverFactor'),
      aromatizationFactor: num0('aromatizationFactor'),
      anabolicAndrogenic: json['anabolicAndrogenic'] as String? ?? '',
      suggestedDoseMg: (json['doseSugeridaMg'] as num?)?.toDouble() ?? 100,
      suggestedFrequencyId: json['freqSugerida'] as String? ?? '2x_week',
      recommendedExams: (json['examesRecomendados'] as List<dynamic>? ?? const <dynamic>[])
          .map((e) => e as String)
          .toList(growable: false),
      multiEsters: esters
          .map((e) => MultiEster.fromJson(e as Map<String, dynamic>))
          .toList(growable: false),
    );
  }
}

class SuggestedItem {
  const SuggestedItem({
    required this.compoundId,
    required this.doseMg,
    required this.frequencyId,
    required this.startWeek,
    required this.endWeek,
    required this.frontload,
  });

  final String compoundId;
  final double doseMg;
  final String frequencyId;
  final int startWeek;
  final int endWeek;
  final bool frontload;

  factory SuggestedItem.fromJson(Map<String, dynamic> json) {
    return SuggestedItem(
      compoundId: json['substanciaId'] as String,
      doseMg: (json['doseMg'] as num).toDouble(),
      frequencyId: json['frequenciaId'] as String,
      startWeek: (json['semanaInicio'] as num).toInt(),
      endWeek: (json['semanaFim'] as num).toInt(),
      frontload: json['frontload'] as bool? ?? false,
    );
  }
}

class SuggestedCycle {
  const SuggestedCycle({
    required this.id,
    required this.label,
    required this.level,
    required this.summary,
    required this.suggestedRoute,
    required this.items,
  });

  final String id;
  final String label;
  final String level;
  final String summary;

  /// 'IM' ou 'SC'.
  final String suggestedRoute;
  final List<SuggestedItem> items;

  factory SuggestedCycle.fromJson(Map<String, dynamic> json) {
    return SuggestedCycle(
      id: json['id'] as String,
      label: json['label'] as String,
      level: json['nivel'] as String? ?? '',
      summary: json['resumo'] as String? ?? '',
      suggestedRoute: json['tipoAplicacaoSugerido'] as String? ?? 'IM',
      items: (json['itens'] as List<dynamic>)
          .map((e) => SuggestedItem.fromJson(e as Map<String, dynamic>))
          .toList(growable: false),
    );
  }
}

class Catalog {
  Catalog({
    required this.frequencies,
    required this.chartColors,
    required this.compounds,
    required this.suggestedCycles,
    required this.crossReactivityFactors,
  })  : _compoundsById = {for (final c in compounds) c.id: c},
        _frequenciesById = {for (final f in frequencies) f.id: f};

  final List<Frequency> frequencies;
  final List<String> chartColors;
  final List<Compound> compounds;

  /// Chave 1: 'masculino' | 'feminino'. Chave 2: id do objetivo.
  final Map<String, Map<String, List<SuggestedCycle>>> suggestedCycles;
  final Map<String, double> crossReactivityFactors;

  final Map<String, Compound> _compoundsById;
  final Map<String, Frequency> _frequenciesById;

  /// Igual ao motor original: id desconhecido cai no primeiro composto.
  Compound compoundById(String id) => _compoundsById[id] ?? compounds.first;

  /// Igual ao motor original: id desconhecido cai em "2x por semana".
  Frequency frequencyById(String id) =>
      _frequenciesById[id] ??
      (frequencies.length > 4 ? frequencies[4] : frequencies.first);

  bool hasCompound(String id) => _compoundsById.containsKey(id);

  List<SuggestedCycle> suggestionsFor(String sexKey, String objectiveId) {
    return suggestedCycles[sexKey]?[objectiveId] ?? const <SuggestedCycle>[];
  }

  factory Catalog.fromJson(Map<String, dynamic> json) {
    final suggested = <String, Map<String, List<SuggestedCycle>>>{};
    final rawSuggested = json['suggestedCycles'] as Map<String, dynamic>;
    rawSuggested.forEach((sexKey, byObjective) {
      final inner = <String, List<SuggestedCycle>>{};
      (byObjective as Map<String, dynamic>).forEach((objectiveId, list) {
        inner[objectiveId] = (list as List<dynamic>)
            .map((e) => SuggestedCycle.fromJson(e as Map<String, dynamic>))
            .toList(growable: false);
      });
      suggested[sexKey] = inner;
    });

    final rawCross = json['crossReactivityFactors'] as Map<String, dynamic>;

    return Catalog(
      frequencies: (json['frequencies'] as List<dynamic>)
          .map((e) => Frequency.fromJson(e as Map<String, dynamic>))
          .toList(growable: false),
      chartColors: (json['chartColors'] as List<dynamic>)
          .map((e) => e as String)
          .toList(growable: false),
      compounds: (json['compounds'] as List<dynamic>)
          .map((e) => Compound.fromJson(e as Map<String, dynamic>))
          .toList(growable: false),
      suggestedCycles: suggested,
      crossReactivityFactors:
          rawCross.map((k, v) => MapEntry(k, (v as num).toDouble())),
    );
  }
}

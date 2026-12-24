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
    this.detectionEmpiricalDays = 0,
    this.detectionMetaboliteNote = '',
    this.sideEffects = const <String>[],
    this.clinicalProfile,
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
  final int detectionEmpiricalDays;
  final String detectionMetaboliteNote;
  final List<String> sideEffects;
  final ClinicalProfile? clinicalProfile;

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
      recommendedExams:
          (json['examesRecomendados'] as List<dynamic>? ?? const <dynamic>[])
              .map((e) => e as String)
              .toList(growable: false),
      multiEsters: esters
          .map((e) => MultiEster.fromJson(e as Map<String, dynamic>))
          .toList(growable: false),
      detectionEmpiricalDays:
          (json['detectionEmpiricalDays'] as num?)?.toInt() ?? 0,
      detectionMetaboliteNote:
          json['detectionMetaboliteNote']?.toString() ?? '',
      sideEffects: _strList(json['colaterais']),
      clinicalProfile: json['clinicalProfile'] is Map<String, dynamic>
          ? ClinicalProfile.fromJson(
              json['clinicalProfile'] as Map<String, dynamic>,
            )
          : null,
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
    this.clinicalCentral,
  }) : _compoundsById = {for (final c in compounds) c.id: c},
       _frequenciesById = {for (final f in frequencies) f.id: f};

  final List<Frequency> frequencies;
  final List<String> chartColors;
  final List<Compound> compounds;

  /// Chave 1: 'masculino' | 'feminino'. Chave 2: id do objetivo.
  final Map<String, Map<String, List<SuggestedCycle>>> suggestedCycles;
  final Map<String, double> crossReactivityFactors;
  final ClinicalCentral? clinicalCentral;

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
      crossReactivityFactors: rawCross.map(
        (k, v) => MapEntry(k, (v as num).toDouble()),
      ),
      clinicalCentral: json['clinicalCentral'] is Map<String, dynamic>
          ? ClinicalCentral.fromJson(
              json['clinicalCentral'] as Map<String, dynamic>,
            )
          : null,
    );
  }
}

String _str(Map<String, dynamic> j, String key) => j[key]?.toString() ?? '';

List<String> _strList(Object? raw) => raw is List
    ? raw.map((e) => e.toString()).toList(growable: false)
    : const <String>[];

List<T> _mapList<T>(Object? raw, T Function(Map<String, dynamic>) fromJson) {
  if (raw is! List) return <T>[];
  final result = <T>[];
  for (final item in raw) {
    if (item is Map<String, dynamic>) {
      result.add(fromJson(item));
    } else if (item is Map) {
      result.add(fromJson(Map<String, dynamic>.from(item)));
    }
  }
  return List<T>.unmodifiable(result);
}

class ClinicalProfile {
  const ClinicalProfile({
    required this.classe,
    required this.mecanismo,
    required this.beneficios,
    required this.doseHomem,
    required this.doseMulher,
    required this.indicacaoMulher,
    required this.virilizacao,
    required this.aromatizacao,
    required this.retencao,
    required this.combinacoesEvitar,
  });

  final String classe;
  final String mecanismo;
  final List<String> beneficios;
  final String doseHomem;
  final String doseMulher;
  final String indicacaoMulher;
  final String virilizacao;
  final String aromatizacao;
  final String retencao;
  final String combinacoesEvitar;

  factory ClinicalProfile.fromJson(Map<String, dynamic> j) => ClinicalProfile(
    classe: _str(j, 'classe'),
    mecanismo: _str(j, 'mecanismo'),
    beneficios: _strList(j['beneficios']),
    doseHomem: _str(j, 'doseHomem'),
    doseMulher: _str(j, 'doseMulher'),
    indicacaoMulher: _str(j, 'indicacaoMulher'),
    virilizacao: _str(j, 'virilizacao'),
    aromatizacao: _str(j, 'aromatizacao'),
    retencao: _str(j, 'retencao'),
    combinacoesEvitar: _str(j, 'combinacoesEvitar'),
  );
}

class ExamSchedulePhase {
  const ExamSchedulePhase({
    required this.fase,
    required this.cor,
    required this.objetivo,
  });

  final String fase;
  final String cor;
  final String objetivo;

  factory ExamSchedulePhase.fromJson(Map<String, dynamic> j) =>
      ExamSchedulePhase(
        fase: _str(j, 'fase'),
        cor: _str(j, 'cor'),
        objetivo: _str(j, 'objetivo'),
      );
}

class ExamPanel {
  const ExamPanel({
    required this.categoria,
    required this.itens,
    required this.itensHomem,
    required this.itensMulher,
  });

  final String categoria;
  final List<String> itens;
  final List<String> itensHomem;
  final List<String> itensMulher;

  List<String> itemsFor(bool isFemale) {
    if (isFemale && itensMulher.isNotEmpty) return itensMulher;
    if (!isFemale && itensHomem.isNotEmpty) return itensHomem;
    return itens;
  }

  factory ExamPanel.fromJson(Map<String, dynamic> j) => ExamPanel(
    categoria: _str(j, 'categoria'),
    itens: _strList(j['itens']),
    itensHomem: _strList(j['itensHomem']),
    itensMulher: _strList(j['itensMulher']),
  );
}

class MedicalExamsData {
  const MedicalExamsData({
    required this.cronograma,
    required this.paineis,
    required this.preparoColeta,
  });

  final List<ExamSchedulePhase> cronograma;
  final List<ExamPanel> paineis;
  final List<String> preparoColeta;

  factory MedicalExamsData.fromJson(Map<String, dynamic> j) => MedicalExamsData(
    cronograma: _mapList(j['cronograma'], ExamSchedulePhase.fromJson),
    paineis: _mapList(j['paineis'], ExamPanel.fromJson),
    preparoColeta: _strList(j['preparoColeta']),
  );
}

class RouteComparison {
  const RouteComparison({
    required this.titulo,
    required this.profundidade,
    required this.agulhas,
    required this.seringa,
    required this.farmacocinetica,
    required this.pele,
    required this.alerta,
  });

  final String titulo;
  final String profundidade;
  final String agulhas;
  final String seringa;
  final String farmacocinetica;
  final String pele;
  final String alerta;

  factory RouteComparison.fromJson(Map<String, dynamic> j) => RouteComparison(
    titulo: _str(j, 'titulo'),
    profundidade: _str(j, 'profundidade'),
    agulhas: _str(j, 'agulhas'),
    seringa: _str(j, 'seringa'),
    farmacocinetica: _str(j, 'farmacocinetica'),
    pele: _str(j, 'pele'),
    alerta: _str(j, 'alerta'),
  );
}

class InjectionSiteInfo {
  const InjectionSiteInfo({
    required this.local,
    required this.via,
    required this.agulha,
    required this.volMax,
    required this.nivel,
    required this.dica,
  });

  final String local;
  final String via;
  final String agulha;
  final String volMax;
  final String nivel;
  final String dica;

  factory InjectionSiteInfo.fromJson(Map<String, dynamic> j) =>
      InjectionSiteInfo(
        local: _str(j, 'local'),
        via: _str(j, 'via'),
        agulha: _str(j, 'agulha'),
        volMax: _str(j, 'volMax'),
        nivel: _str(j, 'nivel'),
        dica: _str(j, 'dica'),
      );
}

class InjectionComplication {
  const InjectionComplication({
    required this.tipo,
    required this.sinal,
    required this.conduta,
  });

  final String tipo;
  final String sinal;
  final String conduta;

  factory InjectionComplication.fromJson(Map<String, dynamic> j) =>
      InjectionComplication(
        tipo: _str(j, 'tipo'),
        sinal: _str(j, 'sinal'),
        conduta: _str(j, 'conduta'),
      );
}

class InjectionGuideData {
  const InjectionGuideData({
    required this.comparativoVias,
    required this.locaisTabela,
    required this.passoAPasso,
    required this.rotacao8Locais,
    required this.complicacoes,
  });

  final Map<String, RouteComparison> comparativoVias;
  final List<InjectionSiteInfo> locaisTabela;
  final List<String> passoAPasso;
  final List<String> rotacao8Locais;
  final List<InjectionComplication> complicacoes;

  factory InjectionGuideData.fromJson(Map<String, dynamic> j) {
    final routes = <String, RouteComparison>{};
    final rawRoutes = j['comparativoVias'];
    if (rawRoutes is Map<String, dynamic>) {
      rawRoutes.forEach((k, v) {
        if (v is Map<String, dynamic>) {
          routes[k] = RouteComparison.fromJson(v);
        }
      });
    }
    return InjectionGuideData(
      comparativoVias: routes,
      locaisTabela: _mapList(j['locaisTabela'], InjectionSiteInfo.fromJson),
      passoAPasso: _strList(j['passoAPasso']),
      rotacao8Locais: _strList(j['rotacao8Locais']),
      complicacoes: _mapList(j['complicacoes'], InjectionComplication.fromJson),
    );
  }
}

class PctProtocol {
  const PctProtocol({
    required this.titulo,
    required this.espera,
    required this.duracao,
    required this.hcg,
    required this.passos,
  });

  final String titulo;
  final String espera;
  final String duracao;
  final String hcg;
  final List<String> passos;

  factory PctProtocol.fromJson(Map<String, dynamic> j) => PctProtocol(
    titulo: _str(j, 'titulo'),
    espera: _str(j, 'espera'),
    duracao: _str(j, 'duracao'),
    hcg: _str(j, 'hcg'),
    passos: _strList(j['passos']),
  );
}

class SupplementInfo {
  const SupplementInfo({
    required this.nome,
    required this.dose,
    required this.foco,
  });

  final String nome;
  final String dose;
  final String foco;

  factory SupplementInfo.fromJson(Map<String, dynamic> j) => SupplementInfo(
    nome: _str(j, 'nome'),
    dose: _str(j, 'dose'),
    foco: _str(j, 'foco'),
  );
}

class MalePctGuide {
  const MalePctGuide({
    required this.intro,
    required this.protocolos,
    required this.suplementosNaturais,
    required this.sinaisRecuperacao,
  });

  final String intro;
  final Map<String, PctProtocol> protocolos;
  final List<SupplementInfo> suplementosNaturais;
  final List<String> sinaisRecuperacao;

  factory MalePctGuide.fromJson(Map<String, dynamic> j) {
    final map = <String, PctProtocol>{};
    final raw = j['protocolos'];
    if (raw is Map<String, dynamic>) {
      raw.forEach((k, v) {
        if (v is Map<String, dynamic>) map[k] = PctProtocol.fromJson(v);
      });
    }
    return MalePctGuide(
      intro: _str(j, 'intro'),
      protocolos: map,
      suplementosNaturais: _mapList(
        j['suplementosNaturais'],
        SupplementInfo.fromJson,
      ),
      sinaisRecuperacao: _strList(j['sinaisRecuperacao']),
    );
  }
}

class FemalePostCycleIssue {
  const FemalePostCycleIssue({required this.titulo, required this.desc});

  final String titulo;
  final String desc;

  factory FemalePostCycleIssue.fromJson(Map<String, dynamic> j) =>
      FemalePostCycleIssue(titulo: _str(j, 'titulo'), desc: _str(j, 'desc'));
}

class FemaleTimelineStep {
  const FemaleTimelineStep({
    required this.sem,
    required this.evento,
    required this.acao,
  });

  final String sem;
  final String evento;
  final String acao;

  factory FemaleTimelineStep.fromJson(Map<String, dynamic> j) =>
      FemaleTimelineStep(
        sem: _str(j, 'sem'),
        evento: _str(j, 'evento'),
        acao: _str(j, 'acao'),
      );
}

class FemalePctGuide {
  const FemalePctGuide({
    required this.intro,
    required this.problemasExclusivos,
    required this.linhaDoTempo,
    required this.podeFazer,
    required this.nuncaFazer,
    required this.suplementosNaturais,
  });

  final String intro;
  final List<FemalePostCycleIssue> problemasExclusivos;
  final List<FemaleTimelineStep> linhaDoTempo;
  final List<String> podeFazer;
  final List<String> nuncaFazer;
  final List<SupplementInfo> suplementosNaturais;

  factory FemalePctGuide.fromJson(Map<String, dynamic> j) => FemalePctGuide(
    intro: _str(j, 'intro'),
    problemasExclusivos: _mapList(
      j['problemasExclusivos'],
      FemalePostCycleIssue.fromJson,
    ),
    linhaDoTempo: _mapList(j['linhaDoTempo'], FemaleTimelineStep.fromJson),
    podeFazer: _strList(j['podeFazer']),
    nuncaFazer: _strList(j['nuncaFazer']),
    suplementosNaturais: _mapList(
      j['suplementosNaturais'],
      SupplementInfo.fromJson,
    ),
  );
}

class PctGuideData {
  const PctGuideData({this.masculino, this.feminino});

  final MalePctGuide? masculino;
  final FemalePctGuide? feminino;

  factory PctGuideData.fromJson(Map<String, dynamic> j) => PctGuideData(
    masculino: j['masculino'] is Map<String, dynamic>
        ? MalePctGuide.fromJson(j['masculino'] as Map<String, dynamic>)
        : null,
    feminino: j['feminino'] is Map<String, dynamic>
        ? FemalePctGuide.fromJson(j['feminino'] as Map<String, dynamic>)
        : null,
  );
}

class SystemRiskInfo {
  const SystemRiskInfo({
    required this.icone,
    required this.sistema,
    required this.risco,
    required this.acao,
  });

  final String icone;
  final String sistema;
  final String risco;
  final String acao;

  factory SystemRiskInfo.fromJson(Map<String, dynamic> j) => SystemRiskInfo(
    icone: _str(j, 'icone'),
    sistema: _str(j, 'sistema'),
    risco: _str(j, 'risco'),
    acao: _str(j, 'acao'),
  );
}

class DangerousCombo {
  const DangerousCombo({required this.combo, required this.motivo});

  final String combo;
  final String motivo;

  factory DangerousCombo.fromJson(Map<String, dynamic> j) =>
      DangerousCombo(combo: _str(j, 'combo'), motivo: _str(j, 'motivo'));
}

class RiskMapData {
  const RiskMapData({
    required this.sistemas,
    required this.naoMisturar,
    required this.redFlagsUrgentes,
  });

  final List<SystemRiskInfo> sistemas;
  final List<DangerousCombo> naoMisturar;
  final List<String> redFlagsUrgentes;

  factory RiskMapData.fromJson(Map<String, dynamic> j) => RiskMapData(
    sistemas: _mapList(j['sistemas'], SystemRiskInfo.fromJson),
    naoMisturar: _mapList(j['naoMisturar'], DangerousCombo.fromJson),
    redFlagsUrgentes: _strList(j['redFlagsUrgentes']),
  );
}

class ClinicalCentral {
  const ClinicalCentral({
    this.medicalExams,
    this.injectionGuide,
    this.pctGuide,
    this.riskMap,
  });

  final MedicalExamsData? medicalExams;
  final InjectionGuideData? injectionGuide;
  final PctGuideData? pctGuide;
  final RiskMapData? riskMap;

  factory ClinicalCentral.fromJson(Map<String, dynamic> j) => ClinicalCentral(
    medicalExams: j['medicalExams'] is Map<String, dynamic>
        ? MedicalExamsData.fromJson(j['medicalExams'] as Map<String, dynamic>)
        : null,
    injectionGuide: j['injectionGuide'] is Map<String, dynamic>
        ? InjectionGuideData.fromJson(
            j['injectionGuide'] as Map<String, dynamic>,
          )
        : null,
    pctGuide: j['pctGuide'] is Map<String, dynamic>
        ? PctGuideData.fromJson(j['pctGuide'] as Map<String, dynamic>)
        : null,
    riskMap: j['riskMap'] is Map<String, dynamic>
        ? RiskMapData.fromJson(j['riskMap'] as Map<String, dynamic>)
        : null,
  );
}

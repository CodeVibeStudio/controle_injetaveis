import 'package:controle_injetaveis/i18n/translations.g.dart';

import '../models/catalog.dart';
import '../models/cycle_plan.dart';
import '../models/simulation_result.dart';
import '../repositories/cycle_plan_repository.dart';
import 'cycle_format.dart';

/// Traduz códigos do motor/catálogo para o idioma ativo.

String frequencyLabel(Frequency f) {
  final s = t.cyclePlanner.frequencies;
  switch (f.id) {
    case 'ed':
      return s.ed;
    case 'eod':
      return s.eod;
    case 'e3d':
      return s.e3d;
    case '3x_week':
      return s.x3Week;
    case '2x_week':
      return s.x2Week;
    case 'e4d':
      return s.e4d;
    case 'e5d':
      return s.e5d;
    case '1x_week':
      return s.x1Week;
    case 'e10d':
      return s.e10d;
    case 'e14d':
      return s.e14d;
    default:
      return f.label;
  }
}

String categoryLabel(String category) {
  final s = t.cyclePlanner.categories;
  switch (category) {
    case 'Testosteronas (Base)':
      return s.testosterone;
    case 'Derivados de DHT (Injetáveis)':
      return s.dht;
    case 'Derivados de Testosterona':
      return s.testosteroneDerivatives;
    case '19-Nors (Nandrolona & Trembolona)':
      return s.nor19;
    case 'Orais (17-aa & DHT)':
      return s.orals;
    case 'GH & Peptídeos':
      return s.peptides;
    default:
      return category;
  }
}

const List<String> objectiveIds = <String>['trt', 'bulking', 'cutting', 'cruising'];

const Map<String, String> _objectiveEmoji = <String, String>{
  'trt': '💉',
  'bulking': '🏋️',
  'cutting': '🔥',
  'cruising': '⚓',
};

String objectiveLabel(String id) {
  final s = t.cyclePlanner.objectives;
  final emoji = _objectiveEmoji[id] ?? '';
  switch (id) {
    case 'trt':
      return '$emoji ${s.trt.label}';
    case 'bulking':
      return '$emoji ${s.bulking.label}';
    case 'cutting':
      return '$emoji ${s.cutting.label}';
    case 'cruising':
      return '$emoji ${s.cruising.label}';
    default:
      return id;
  }
}

String sexLabel(Sex sex) => sex == Sex.male
    ? t.cyclePlanner.profile.male
    : t.cyclePlanner.profile.female;

String routeLabel(InjectionRoute route) => route == InjectionRoute.im
    ? t.cyclePlanner.profile.im
    : t.cyclePlanner.profile.sc;

String riskLevelLabel(RiskLevel level) {
  final s = t.cyclePlanner.risk.levels;
  switch (level) {
    case RiskLevel.low:
      return s.low;
    case RiskLevel.moderate:
      return s.moderate;
    case RiskLevel.high:
      return s.high;
    case RiskLevel.veryHigh:
      return s.veryHigh;
  }
}

String severityLabel(RiskSeverity severity) {
  final s = t.cyclePlanner.risk.severity;
  switch (severity) {
    case RiskSeverity.critical:
      return s.critical;
    case RiskSeverity.high:
      return s.high;
    case RiskSeverity.medium:
      return s.medium;
    case RiskSeverity.low:
      return s.low;
  }
}

String crossLevelLabel(CrossLevel level) {
  final s = t.cyclePlanner.charts.crossLevel;
  switch (level) {
    case CrossLevel.veryHigh:
      return s.veryHigh;
    case CrossLevel.moderate:
      return s.moderate;
    case CrossLevel.mild:
      return s.mild;
  }
}

String aromLabel(String code) {
  final s = t.cyclePlanner.risk.arom;
  switch (code) {
    case 'lowE2':
      return s.lowE2;
    case 'veryLow':
      return s.veryLow;
    case 'mild':
      return s.mild;
    case 'moderate':
      return s.moderate;
    case 'high':
      return s.high;
    case 'veryHigh':
      return s.veryHigh;
    default:
      return s.none;
  }
}

String fertilityLabel(CodedText text) {
  final s = t.cyclePlanner.risk.fertility;
  switch (text.code) {
    case 'severe':
      return s.severe(count: text.params['count'] ?? 0);
    case 'high19Nor':
      return s.high19Nor(name: text.params['name'] ?? '');
    case 'modHighMale':
      return s.modHighMale;
    case 'modHighFemale':
      return s.modHighFemale;
    case 'modMale':
      return s.modMale;
    case 'modFemale':
      return s.modFemale;
    case 'mild':
      return s.mild;
    default:
      return s.none;
  }
}

String barLabel(RiskBar bar, HeuristicResult heuristic) {
  final s = t.cyclePlanner.risk.bars;
  switch (bar.id) {
    case 'suppression':
      return s.suppression(
          value: CycleFormat.number(bar.params['value'] as num));
    case 'liver':
      return s.liver(value: CycleFormat.number(bar.params['value'] as num));
    case 'aromatization':
      return s.aromatization(label: aromLabel(heuristic.aromLabelCode));
    case 'complexity':
      final count = bar.params['count'] as int;
      return count == 1 ? s.complexityOne : s.complexityMany(count: count);
    case 'fertility':
      return s.fertility(label: fertilityLabel(heuristic.fertilityLabel));
    default:
      return bar.id;
  }
}

String tpcDateLabel(CycleSummary summary, Sex sex) {
  final date = summary.tpcStartDate;
  if (date == null) return t.cyclePlanner.summary.tpcNotApplicable;
  final formatted = CycleFormat.date(date);
  return sex == Sex.female
      ? t.cyclePlanner.summary.postCycleHpo(date: formatted)
      : formatted;
}

/// Título e descrição de um alerta, já no idioma ativo.
({String title, String desc}) flagText(RiskFlag flag, HeuristicResult h) {
  final f = t.cyclePlanner.flags;
  final p = flag.params;
  switch (flag.code) {
    case 'femaleContraindicated':
      return (
        title: f.femaleContraindicated.title(names: p['names'] ?? ''),
        desc: f.femaleContraindicated.desc,
      );
    case 'femaleStanozolol':
      return (title: f.femaleStanozolol.title, desc: f.femaleStanozolol.desc);
    case 'femaleStack':
      return (
        title: f.femaleStack.title(count: p['count'] ?? 0),
        desc: f.femaleStack.desc,
      );
    case 'femaleLongDuration':
      return (
        title: f.femaleLongDuration.title(weeks: p['weeks'] ?? 0),
        desc: f.femaleLongDuration.desc,
      );
    case 'noTestosteroneBase':
      return (
        title: f.noTestosteroneBase.title,
        desc: f.noTestosteroneBase.desc,
      );
    case 'double19Nor':
      return (title: f.double19Nor.title, desc: f.double19Nor.desc);
    case 'scHighVolume':
      return (title: f.scHighVolume.title, desc: f.scHighVolume.desc);
    case 'scActive':
      return (title: f.scActive.title, desc: f.scActive.desc);
    case 'has19Nor':
      return (
        title: f.has19Nor.title,
        desc: f.has19Nor.desc(names: p['names'] ?? ''),
      );
    case 'stackedOrals':
      return (
        title: f.stackedOrals.title,
        desc: f.stackedOrals.desc(count: p['count'] ?? 0),
      );
    case 'prolongedOral':
      return (
        title: f.prolongedOral.title(weeks: p['weeks'] ?? 0),
        desc: f.prolongedOral.desc,
      );
    case 'aromHigh':
      return (
        title: f.aromHigh.title(label: aromLabel(h.aromLabelCode)),
        desc: f.aromHigh.desc,
      );
    case 'aromMedium':
      final dose = CycleFormat.number(p['dose'] as num, decimals: 0);
      final hint = p['hint'] == true;
      final parts = <String>[
        f.aromMedium.desc(dose: dose),
        if (hint) f.aromMedium.hint,
        f.aromMedium.descEnd,
      ];
      return (
        title: f.aromMedium.title(label: aromLabel(h.aromLabelCode)),
        desc: parts.join(' '),
      );
    case 'e2Suppression':
      return (title: f.e2Suppression.title, desc: f.e2Suppression.desc);
    case 'hptSuppressionFemale':
      return (
        title: f.hptSuppressionFemale.title,
        desc: f.hptSuppressionFemale.desc,
      );
    case 'hptSuppressionMale':
      return (
        title: f.hptSuppressionMale.title,
        desc: f.hptSuppressionMale.desc,
      );
    case 'highWeeklyLoad':
      return (
        title: f.highWeeklyLoad.title(
          dose: CycleFormat.number(p['dose'] as num, decimals: 0),
          perKg: CycleFormat.number(p['perKg'] as num),
        ),
        desc: f.highWeeklyLoad.desc,
      );
    case 'ultraLongHalfLife':
      return (
        title: f.ultraLongHalfLife.title(
          name: p['name'] ?? '',
          days: CycleFormat.number(p['days'] as num),
        ),
        desc: f.ultraLongHalfLife.desc,
      );
    default:
      return (title: f.conservative.title, desc: f.conservative.desc);
  }
}

String repositoryErrorText(Object error) {
  final e = t.cyclePlanner.errors;
  if (error is CycleRepositoryException) {
    switch (error.error) {
      case CycleRepositoryError.notAuthenticated:
        return e.notAuthenticated;
      case CycleRepositoryError.loadFailed:
        return e.loadFailed;
      case CycleRepositoryError.saveFailed:
        return e.saveFailed;
      case CycleRepositoryError.deleteFailed:
        return e.deleteFailed;
    }
  }
  return e.generic;
}

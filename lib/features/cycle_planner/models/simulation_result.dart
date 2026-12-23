/// Saída do simulador. Dart puro: textos viajam como códigos + parâmetros
/// e são traduzidos pela UI (zero strings de interface no motor).
library;

import 'catalog.dart';
import 'cycle_plan.dart';

enum RiskSeverity { critical, high, medium, low }

enum RiskLevel { low, moderate, high, veryHigh }

enum TpcType { none, shortInjectable, longInjectable, oral }

enum CrossLevel { veryHigh, moderate, mild }

/// Texto de interface representado por código estável + parâmetros.
class CodedText {
  const CodedText(this.code, [this.params = const <String, Object>{}]);

  final String code;
  final Map<String, Object> params;
}

class RiskFlag {
  const RiskFlag(this.severity, this.code,
      [this.params = const <String, Object>{}]);

  final RiskSeverity severity;
  final String code;
  final Map<String, Object> params;
}

class RiskBar {
  const RiskBar({
    required this.id,
    required this.score,
    required this.max,
    required this.colorHex,
    this.params = const <String, Object>{},
  });

  /// suppression | liver | aromatization | complexity | fertility
  final String id;
  final int score;
  final int max;
  final String colorHex;
  final Map<String, Object> params;
}

class HeuristicResult {
  const HeuristicResult({
    required this.total,
    required this.level,
    required this.colorHex,
    required this.bars,
    required this.flags,
    required this.aromLabelCode,
    required this.fertilityLabel,
  });

  final int total;
  final RiskLevel level;
  final String colorHex;
  final List<RiskBar> bars;
  final List<RiskFlag> flags;
  final String aromLabelCode;
  final CodedText fertilityLabel;
}

class CompoundRun {
  const CompoundRun({
    required this.index,
    required this.colorHex,
    required this.substance,
    required this.frequency,
    required this.startWeek,
    required this.endWeek,
    required this.durationWeeks,
    required this.doseMg,
    required this.frontload,
    required this.weeklyDose,
    required this.totalCycleDose,
    required this.schedule,
    required this.effectiveHalfLife,
    required this.baseHalfLife,
    required this.effectiveRoute,
    required this.pkDetectionDays,
  });

  final int index;
  final String colorHex;
  final Compound substance;
  final Frequency frequency;
  final int startWeek;
  final int endWeek;
  final int durationWeeks;
  final double doseMg;
  final bool frontload;
  final double weeklyDose;
  final double totalCycleDose;

  /// Dias (desde o dia 0) de cada aplicação.
  final List<double> schedule;
  final double effectiveHalfLife;
  final double baseHalfLife;

  /// 'IM', 'SC', 'Oral' ou 'SubQ'.
  final String effectiveRoute;
  final int pkDetectionDays;

  int get applications => schedule.length;
}

class ChartSeries {
  const ChartSeries({
    required this.id,
    required this.label,
    required this.fullName,
    required this.colorHex,
    required this.values,
    required this.peakMg,
  });

  final String id;
  final String label;
  final String fullName;
  final String colorHex;
  final List<double> values;
  final double peakMg;
}

class CrossReactiveCompound {
  const CrossReactiveCompound({
    required this.name,
    required this.factor,
    required this.level,
  });

  final String name;
  final double factor;
  final CrossLevel level;
}

class SerumTestosterone {
  const SerumTestosterone({
    required this.real,
    required this.min,
    required this.max,
    required this.withCrossReactivity,
    required this.sensitivityPct,
    required this.peak,
    required this.stablePeak,
    required this.stableTrough,
    required this.stableAverage,
    required this.oscillationPct,
    required this.peakCross,
    required this.averageCross,
    required this.troughCross,
    required this.crossDiffPeak,
    required this.crossDiffAverage,
    required this.crossDiffPct,
    required this.hasCrossReactivity,
    required this.crossCompounds,
  });

  final List<int> real;
  final List<int> min;
  final List<int> max;
  final List<int> withCrossReactivity;
  final int sensitivityPct;
  final int peak;
  final int stablePeak;
  final int stableTrough;
  final int stableAverage;
  final int oscillationPct;
  final int peakCross;
  final int averageCross;
  final int troughCross;
  final int crossDiffPeak;
  final int crossDiffAverage;
  final int crossDiffPct;
  final bool hasCrossReactivity;
  final List<CrossReactiveCompound> crossCompounds;
}

class CycleConfig {
  const CycleConfig({
    required this.weightKg,
    required this.sex,
    required this.route,
    required this.sensitivityPct,
    required this.startDate,
    required this.endDate,
    required this.maxEndWeek,
    required this.totalChartWeeks,
  });

  final double weightKg;
  final Sex sex;
  final InjectionRoute route;
  final int sensitivityPct;
  final DateTime startDate;
  final DateTime endDate;
  final int maxEndWeek;
  final int totalChartWeeks;
}

class CycleSummary {
  const CycleSummary({
    required this.peakWeeklyDose,
    required this.weeklyDosePerKg,
    required this.totalInjections,
    required this.totalOralDoses,
    required this.longestHalfLifeName,
    required this.longestHalfLifeDays,
    required this.longestHalfLifeScExtended,
    required this.daysUntilTpc,
    required this.tpcType,
    required this.tpcStartDate,
    required this.cycleOscillationPct,
    required this.suppressionIndex,
    required this.liverStress,
    required this.peakTotalMg,
    required this.exams,
  });

  final double peakWeeklyDose;
  final double weeklyDosePerKg;
  final int totalInjections;
  final int totalOralDoses;
  final String? longestHalfLifeName;
  final double longestHalfLifeDays;
  final bool longestHalfLifeScExtended;
  final int? daysUntilTpc;
  final TpcType tpcType;
  final DateTime? tpcStartDate;
  final int cycleOscillationPct;
  final double suppressionIndex;
  final double liverStress;
  final double peakTotalMg;
  final List<String> exams;

  int get totalApplications => totalInjections + totalOralDoses;
}

class ChartData {
  const ChartData({
    required this.timesDays,
    required this.series,
    required this.totalExposure,
    required this.peakTotalMg,
  });

  final List<double> timesDays;
  final List<ChartSeries> series;
  final List<double> totalExposure;
  final double peakTotalMg;
}

class SimulationResult {
  const SimulationResult({
    required this.config,
    required this.compounds,
    required this.summary,
    required this.heuristic,
    required this.chart,
    required this.serum,
  });

  final CycleConfig config;
  final List<CompoundRun> compounds;
  final CycleSummary summary;
  final HeuristicResult heuristic;
  final ChartData chart;

  /// Nulo quando o ciclo não tem base de testosterona.
  final SerumTestosterone? serum;
}

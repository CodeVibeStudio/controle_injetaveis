/// Simulador completo do ciclo: curvas, testosterona sérica, TPC,
/// score heurístico e alertas. Dart puro (sem BuildContext).
/// Port fiel de `simulateCycle` em `cycle_simulator_engine.js`.
library;

import 'dart:math' as math;

import '../models/catalog.dart';
import '../models/cycle_plan.dart';
import '../models/simulation_result.dart';
import 'pk_engine.dart';

double _round1(double v) => double.parse(v.toStringAsFixed(1));
double _round2(double v) => double.parse(v.toStringAsFixed(2));

/// Equivalente a `Math.round` do JavaScript (meio para cima).
int _jsRound(double v) => (v + 0.5).floor();

DateTime _addDays(DateTime base, double days) {
  return DateTime(base.year, base.month, base.day + _jsRound(days));
}

/// Retorna `null` quando não há nenhum item válido para simular.
SimulationResult? simulateCycle(CyclePlan plan, Catalog catalog) {
  final weightKg = math.max(30.0, plan.weightKg > 0 ? plan.weightKg : 80.0);
  final sex = plan.sex;
  final route = plan.route;
  final isSc = route == InjectionRoute.sc;

  final sensitivityPct =
      math.max(-50, math.min(50, _jsRound(plan.sensitivityPct / 10) * 10));
  final sensitivityFactor = 1 + sensitivityPct / 100;
  final startDate = DateTime(
    plan.startDate.year,
    plan.startDate.month,
    plan.startDate.day,
  );

  final validItems = plan.items
      .where((i) =>
          i.compoundId.isNotEmpty && i.doseMg > 0 && i.endWeek >= i.startWeek)
      .toList(growable: false);
  if (validItems.isEmpty) return null;

  final chartColors = catalog.chartColors;
  final crossReactivity = catalog.crossReactivityFactors;

  var maxEndWeek = 0;
  var maxHalfLifeDays = 0.0;
  Compound? maxHalfLifeCompound;
  var pctAnchorDay = 0.0;
  var pctAnchorHalfLife = 0.0;
  var totalInjections = 0;
  var totalOralDoses = 0;

  final runs = <CompoundRun>[];
  for (var index = 0; index < validItems.length; index++) {
    final item = validItems[index];
    final substance = catalog.compoundById(item.compoundId);
    final frequency = catalog.frequencyById(item.frequencyId);
    final startWeek = math.max(1, item.startWeek);
    final endWeek = math.max(startWeek, item.endWeek);
    final doseMg = math.max(0.1, item.doseMg);
    final frontload = item.frontload;
    final durationWeeks = endWeek - startWeek + 1;
    final schedule = generateDoseSchedule(startWeek, endWeek, frequency);
    final applications = schedule.length;
    final weeklyDose = _round2(doseMg * frequency.perWeek);
    final totalCycleDose =
        _round1(doseMg * applications + (frontload ? doseMg : 0));

    if (substance.isOral) {
      totalOralDoses += applications;
    } else {
      totalInjections += applications;
    }
    if (endWeek > maxEndWeek) maxEndWeek = endWeek;

    final hlMult = substance.isIm && isSc ? subqHalfLifeMultiplier : 1.0;
    final baseHalfLife = substance.multiEsters.isNotEmpty
        ? substance.multiEsters.map((e) => e.halfLifeDays).reduce(math.max)
        : substance.halfLifeDays;
    final effectiveHalfLife = _round2(baseHalfLife * hlMult);

    if (effectiveHalfLife > maxHalfLifeDays) {
      maxHalfLifeDays = effectiveHalfLife;
      maxHalfLifeCompound = substance;
    }

    final lastDoseDay = schedule.isNotEmpty ? schedule.last : endWeek * 7.0;
    if (substance.suppressionFactor > 0 &&
        lastDoseDay + effectiveHalfLife * 4.5 >
            pctAnchorDay + pctAnchorHalfLife * 4.5) {
      pctAnchorDay = lastDoseDay;
      pctAnchorHalfLife = effectiveHalfLife;
    }

    runs.add(CompoundRun(
      index: index,
      colorHex: chartColors[index % chartColors.length],
      substance: substance,
      frequency: frequency,
      startWeek: startWeek,
      endWeek: endWeek,
      durationWeeks: durationWeeks,
      doseMg: doseMg,
      frontload: frontload,
      weeklyDose: weeklyDose,
      totalCycleDose: totalCycleDose,
      schedule: schedule,
      effectiveHalfLife: effectiveHalfLife,
      baseHalfLife: baseHalfLife,
      effectiveRoute:
          substance.isIm ? route.code : substance.via,
      pkDetectionDays: math.max(5, _jsRound(effectiveHalfLife * 14.6)),
    ));
  }

  // Dose semanal de pico.
  var peakWeeklyDose = 0.0;
  for (var week = 1; week <= maxEndWeek; week++) {
    var weekTotal = 0.0;
    for (final c in runs) {
      if (week >= c.startWeek && week <= c.endWeek) weekTotal += c.weeklyDose;
    }
    if (weekTotal > peakWeeklyDose) peakWeeklyDose = weekTotal;
  }
  final weeklyDosePerKg = _round2(peakWeeklyDose / weightKg);

  // Grade de tempo.
  final washoutWeeks =
      math.max(4, math.min(18, (maxHalfLifeDays * 7.5 / 7).ceil()));
  final totalChartWeeks = maxEndWeek + washoutWeeks;
  final totalDays = totalChartWeeks * 7;
  final stepDays = totalDays > 220 ? 0.5 : 0.25;
  final times = <double>[];
  for (double t = 0; t <= totalDays; t += stepDays) {
    times.add(double.parse(t.toStringAsFixed(3)));
  }

  // Séries de exposição por composto.
  final series = <ChartSeries>[];
  for (final run in runs) {
    final values = List<double>.filled(times.length, 0);
    for (var k = 0; k < times.length; k++) {
      final t = times[k];
      var amount = 0.0;
      for (var i = 0; i < run.schedule.length; i++) {
        final doseDay = run.schedule[i];
        if (doseDay > t) break;
        final dt = t - doseDay;
        if (dt > run.effectiveHalfLife * 16 + 5) continue;
        final dose = i == 0 && run.frontload ? run.doseMg * 2 : run.doseMg;
        amount += calculateCompoundExposure(run.substance, dose, dt, route);
      }
      values[k] = _round2(amount);
    }
    final peak = values.fold<double>(0, math.max);
    series.add(ChartSeries(
      id: '${run.substance.id}-${run.index}',
      label: run.substance.shortName,
      fullName: run.substance.name,
      colorHex: run.colorHex,
      values: values,
      peakMg: _round1(peak),
    ));
  }

  final totalExposure = List<double>.generate(times.length, (idx) {
    var sum = 0.0;
    for (final s in series) {
      sum += s.values[idx];
    }
    return _round2(sum);
  });
  final peakTotalMg = math.max(totalExposure.fold<double>(0, math.max), 10.0);

  final serum = _estimateSerum(
    runs: runs,
    times: times,
    route: route,
    weightKg: weightKg,
    sensitivityPct: sensitivityPct,
    sensitivityFactor: sensitivityFactor,
    crossReactivity: crossReactivity,
  );

  // Oscilação pico-vale da exposição total.
  final oscStartDay = math.max(7.0, maxEndWeek * 0.5 * 7);
  final oscEndDay = math.max(oscStartDay + 3, maxEndWeek * 7 - 1.0);
  final oscWindow = <double>[];
  for (var i = 0; i < times.length; i++) {
    final d = times[i];
    if (d >= oscStartDay && d <= oscEndDay) oscWindow.add(totalExposure[i]);
  }
  final oscPeak =
      oscWindow.isNotEmpty ? oscWindow.reduce(math.max) : peakTotalMg;
  final oscTrough = oscWindow.isNotEmpty ? oscWindow.reduce(math.min) : 0.0;
  final cycleOscillationPct =
      oscPeak > 0 ? _jsRound(((oscPeak - oscTrough) / oscPeak) * 100) : 0;

  // Tipo e data da TPC.
  final hasSuppression = runs.any((c) => c.substance.suppressionFactor > 0);
  final hasInjectableSuppression =
      runs.any((c) => c.substance.suppressionFactor > 0 && !c.substance.isOral);
  var tpcType = TpcType.none;
  if (hasSuppression) {
    if (hasInjectableSuppression) {
      tpcType = pctAnchorHalfLife <= 3.5
          ? TpcType.shortInjectable
          : TpcType.longInjectable;
    } else {
      tpcType = TpcType.oral;
    }
  }
  final int? daysUntilTpc = hasSuppression
      ? _jsRound(pctAnchorDay + math.max(3.0, pctAnchorHalfLife * 4.5))
      : null;
  final tpcStartDate =
      daysUntilTpc == null ? null : _addDays(startDate, daysUntilTpc.toDouble());
  final endDate = _addDays(startDate, maxEndWeek * 7.0);

  // ---------------------------------------------------------------------
  // Score heurístico (0-100)
  // ---------------------------------------------------------------------
  final compounds19Nor = runs.where((c) => c.substance.is19Nor).toList();

  // 1. Supressão HPT (máx 30)
  var rawSuppression = 0.0;
  for (final c in runs) {
    if (c.substance.suppressionFactor > 0) {
      final durFactor = math.min(1.6, c.durationWeeks / 8);
      rawSuppression +=
          (c.weeklyDose / 35) * c.substance.suppressionFactor * durFactor;
    }
  }
  final suppressionIndex = _round2(rawSuppression);
  final suppressionScore = hasSuppression
      ? math.min(
          30,
          _jsRound(10 +
              18 * (1 - math.exp(-rawSuppression / 7.5)) +
              (compounds19Nor.isNotEmpty ? 4 : 0)),
        )
      : 0;

  // 2. Estresse hepático (máx 25)
  var rawLiver = 0.0;
  var maxSimultaneousOrals17aa = 0;
  var maxOral17aaWeeks = 0;
  for (var week = 1; week <= maxEndWeek; week++) {
    final active = runs
        .where((c) =>
            c.substance.isOral17aa && week >= c.startWeek && week <= c.endWeek)
        .length;
    if (active > maxSimultaneousOrals17aa) maxSimultaneousOrals17aa = active;
  }
  for (final c in runs) {
    if (c.substance.liverFactor > 0) {
      if (c.substance.isOral17aa && c.durationWeeks > maxOral17aaWeeks) {
        maxOral17aaWeeks = c.durationWeeks;
      }
      final dailyDose = c.weeklyDose / 7;
      rawLiver +=
          (dailyDose / 20) * c.substance.liverFactor * (c.durationWeeks / 4);
    }
  }
  final liverStress = _round2(rawLiver);
  final liverScore = math.min(
    25,
    _jsRound(liverStress * 4.2 + (maxSimultaneousOrals17aa >= 2 ? 5 : 0)),
  );

  // 3. Aromatização (máx 20)
  var rawArom = 0.0;
  var hasAromatizing = false;
  for (final c in runs) {
    if (c.substance.aromatizationFactor > 0) hasAromatizing = true;
    rawArom += (c.weeklyDose / 250) * c.substance.aromatizationFactor;
  }
  final aromMultiplier =
      isSc ? 0.88 : (cycleOscillationPct >= 26 ? 1.15 : 1.0);
  final effArom = _round2(rawArom > 0 ? rawArom * aromMultiplier : rawArom);

  var aromScore = 0;
  var aromLabelCode = 'none';
  if (effArom <= 0) {
    if (effArom < -0.35 && hasAromatizing) {
      aromScore = 5;
      aromLabelCode = 'lowE2';
    } else if (hasAromatizing) {
      aromScore = 2;
      aromLabelCode = 'veryLow';
    }
  } else {
    aromScore = math.min(20, math.max(2, _jsRound(effArom * 8.5)));
    if (aromScore <= 5) {
      aromLabelCode = 'mild';
    } else if (aromScore <= 11) {
      aromLabelCode = 'moderate';
    } else if (aromScore <= 16) {
      aromLabelCode = 'high';
    } else {
      aromLabelCode = 'veryHigh';
    }
  }

  // 4. Complexidade e carga (máx 15)
  final numCompounds = runs.length;
  var complexityScore = 0;
  if (numCompounds == 2) {
    complexityScore = 3;
  } else if (numCompounds == 3) {
    complexityScore = 7;
  } else if (numCompounds == 4) {
    complexityScore = 10;
  } else if (numCompounds >= 5) {
    complexityScore = 13;
  }
  if (weeklyDosePerKg >= 10) {
    complexityScore += 6;
  } else if (weeklyDosePerKg >= 6) {
    complexityScore += 4;
  } else if (weeklyDosePerKg >= 3) {
    complexityScore += 2;
  }
  complexityScore = math.min(15, complexityScore);

  // 5. Fertilidade (máx 10)
  var fertilityScore = 0;
  var fertilityLabel = const CodedText('none');
  if (compounds19Nor.length >= 2) {
    fertilityScore = 10;
    fertilityLabel =
        CodedText('severe', <String, Object>{'count': compounds19Nor.length});
  } else if (compounds19Nor.length == 1) {
    fertilityScore = compounds19Nor.first.durationWeeks >= 10 ? 10 : 8;
    fertilityLabel = CodedText('high19Nor',
        <String, Object>{'name': compounds19Nor.first.substance.shortName});
  } else if (hasSuppression) {
    if (maxEndWeek >= 8 && peakWeeklyDose >= 150) {
      fertilityScore = 6;
      fertilityLabel = CodedText(
          sex == Sex.female ? 'modHighFemale' : 'modHighMale');
    } else if (maxEndWeek >= 4 && peakWeeklyDose >= 70) {
      fertilityScore = 4;
      fertilityLabel =
          CodedText(sex == Sex.female ? 'modFemale' : 'modMale');
    } else {
      fertilityScore = 2;
      fertilityLabel = const CodedText('mild');
    }
  }

  final baseTotalScore = math.min(
    100,
    suppressionScore +
        liverScore +
        aromScore +
        complexityScore +
        fertilityScore,
  );

  // ---------------------------------------------------------------------
  // Alertas
  // ---------------------------------------------------------------------
  final flags = <RiskFlag>[];
  final hasTestBase = runs.any((c) => c.substance.isTestosteroneBase);
  final compoundIds = runs.map((c) => c.substance.id).toSet();
  var femalePenalty = 0;

  if (sex == Sex.female) {
    final contraindicated = runs.where((c) {
      final id = c.substance.id;
      return c.substance.isTestosteroneBase ||
          id.startsWith('trembolona') ||
          id == 'trestolona-acetato' ||
          id == 'dianabol' ||
          id == 'hemogenin' ||
          id == 'superdrol' ||
          id == 'halotestin';
    }).toList();
    if (contraindicated.isNotEmpty) {
      femalePenalty += 25;
      flags.add(RiskFlag(
        RiskSeverity.critical,
        'femaleContraindicated',
        <String, Object>{
          'names': contraindicated.map((c) => c.substance.shortName).join(', '),
        },
      ));
    }
    if (runs.any((c) => c.substance.id.startsWith('stanozolol'))) {
      femalePenalty += 15;
      flags.add(const RiskFlag(RiskSeverity.high, 'femaleStanozolol'));
    }
    if (runs.length > 1) {
      femalePenalty += 12;
      flags.add(RiskFlag(RiskSeverity.high, 'femaleStack',
          <String, Object>{'count': runs.length}));
    }
    if (maxEndWeek > 10) {
      flags.add(RiskFlag(RiskSeverity.medium, 'femaleLongDuration',
          <String, Object>{'weeks': maxEndWeek}));
    }
  } else if (hasSuppression && !hasTestBase) {
    flags.add(const RiskFlag(RiskSeverity.high, 'noTestosteroneBase'));
  }

  if ((compoundIds.contains('trembolona-acetato') ||
          compoundIds.contains('trembolona-enantato')) &&
      (compoundIds.contains('deca-nandrolona') ||
          compoundIds.contains('npp-nandrolona'))) {
    flags.add(const RiskFlag(RiskSeverity.critical, 'double19Nor'));
  }

  if (isSc && runs.any((c) => c.substance.isIm)) {
    final highVolumeSc = runs.any((c) => c.substance.isIm && c.doseMg >= 200);
    flags.add(RiskFlag(
      highVolumeSc ? RiskSeverity.medium : RiskSeverity.low,
      highVolumeSc ? 'scHighVolume' : 'scActive',
    ));
  }

  if (compounds19Nor.isNotEmpty) {
    flags.add(RiskFlag(RiskSeverity.high, 'has19Nor', <String, Object>{
      'names': compounds19Nor.map((c) => c.substance.shortName).join(' + '),
    }));
  }

  if (maxSimultaneousOrals17aa >= 2) {
    flags.add(RiskFlag(RiskSeverity.critical, 'stackedOrals',
        <String, Object>{'count': maxSimultaneousOrals17aa}));
  }

  if (maxOral17aaWeeks > 6) {
    flags.add(RiskFlag(RiskSeverity.high, 'prolongedOral',
        <String, Object>{'weeks': maxOral17aaWeeks}));
  }

  if (aromScore >= 12) {
    flags.add(const RiskFlag(RiskSeverity.high, 'aromHigh'));
  } else if (aromScore >= 6) {
    flags.add(RiskFlag(RiskSeverity.medium, 'aromMedium', <String, Object>{
      'dose': peakWeeklyDose,
      'hint': cycleOscillationPct >= 26 && route == InjectionRoute.im,
    }));
  } else if (effArom < -0.35 && hasTestBase) {
    flags.add(const RiskFlag(RiskSeverity.medium, 'e2Suppression'));
  }

  if (hasSuppression && compounds19Nor.isEmpty && fertilityScore >= 4) {
    flags.add(RiskFlag(
      RiskSeverity.medium,
      sex == Sex.female ? 'hptSuppressionFemale' : 'hptSuppressionMale',
    ));
  }

  if (weeklyDosePerKg >= 10) {
    flags.add(RiskFlag(RiskSeverity.high, 'highWeeklyLoad', <String, Object>{
      'dose': peakWeeklyDose,
      'perKg': weeklyDosePerKg,
    }));
  }

  if (maxHalfLifeDays >= 12) {
    flags.add(RiskFlag(RiskSeverity.medium, 'ultraLongHalfLife',
        <String, Object>{
      'name': maxHalfLifeCompound?.shortName ?? '',
      'days': maxHalfLifeDays,
    }));
  }

  if (flags.isEmpty) {
    flags.add(const RiskFlag(RiskSeverity.low, 'conservative'));
  }

  final exams = <String>{};
  for (final c in runs) {
    exams.addAll(c.substance.recommendedExams);
  }

  final finalScore = math.min(100, baseTotalScore + femalePenalty);
  var level = RiskLevel.low;
  var levelColor = '#10b981';
  if (finalScore >= 76) {
    level = RiskLevel.veryHigh;
    levelColor = '#ef4444';
  } else if (finalScore >= 56) {
    level = RiskLevel.high;
    levelColor = '#f97316';
  } else if (finalScore >= 31) {
    level = RiskLevel.moderate;
    levelColor = '#f59e0b';
  }

  final bars = <RiskBar>[
    RiskBar(
      id: 'suppression',
      score: suppressionScore,
      max: 30,
      colorHex: suppressionScore >= 20
          ? '#ef4444'
          : suppressionScore >= 12
              ? '#f59e0b'
              : '#10b981',
      params: <String, Object>{'value': suppressionIndex},
    ),
    RiskBar(
      id: 'liver',
      score: liverScore,
      max: 25,
      colorHex: liverScore >= 15
          ? '#ef4444'
          : liverScore >= 8
              ? '#f59e0b'
              : '#10b981',
      params: <String, Object>{'value': liverStress},
    ),
    RiskBar(
      id: 'aromatization',
      score: aromScore,
      max: 20,
      colorHex: aromScore >= 14
          ? '#ef4444'
          : aromScore >= 7
              ? '#f59e0b'
              : '#10b981',
    ),
    RiskBar(
      id: 'complexity',
      score: complexityScore,
      max: 15,
      colorHex: complexityScore >= 10 ? '#f59e0b' : '#00f2fe',
      params: <String, Object>{'count': numCompounds},
    ),
    RiskBar(
      id: 'fertility',
      score: fertilityScore,
      max: 10,
      colorHex: fertilityScore >= 8
          ? '#ef4444'
          : fertilityScore >= 4
              ? '#f59e0b'
              : '#10b981',
    ),
  ];

  return SimulationResult(
    config: CycleConfig(
      weightKg: weightKg,
      sex: sex,
      route: route,
      sensitivityPct: sensitivityPct,
      startDate: startDate,
      endDate: endDate,
      maxEndWeek: maxEndWeek,
      totalChartWeeks: totalChartWeeks,
    ),
    compounds: runs,
    summary: CycleSummary(
      peakWeeklyDose: _round2(peakWeeklyDose),
      weeklyDosePerKg: weeklyDosePerKg,
      totalInjections: totalInjections,
      totalOralDoses: totalOralDoses,
      longestHalfLifeName: maxHalfLifeCompound?.shortName,
      longestHalfLifeDays: maxHalfLifeDays,
      longestHalfLifeScExtended:
          isSc && (maxHalfLifeCompound?.isIm ?? false),
      daysUntilTpc: daysUntilTpc,
      tpcType: tpcType,
      tpcStartDate: tpcStartDate,
      cycleOscillationPct: cycleOscillationPct,
      suppressionIndex: suppressionIndex,
      liverStress: liverStress,
      peakTotalMg: _round1(peakTotalMg),
      exams: exams.toList(growable: false),
    ),
    heuristic: HeuristicResult(
      total: finalScore,
      level: level,
      colorHex: levelColor,
      bars: bars,
      flags: flags,
      aromLabelCode: aromLabelCode,
      fertilityLabel: fertilityLabel,
    ),
    chart: ChartData(
      timesDays: times,
      series: series,
      totalExposure: totalExposure,
      peakTotalMg: peakTotalMg,
    ),
    serum: serum,
  );
}

/// Testosterona sérica estimada (ng/dL). Nulo sem base de testosterona.
SerumTestosterone? _estimateSerum({
  required List<CompoundRun> runs,
  required List<double> times,
  required InjectionRoute route,
  required double weightKg,
  required int sensitivityPct,
  required double sensitivityFactor,
  required Map<String, double> crossReactivity,
}) {
  final testBases = runs.where((c) => c.substance.isTestosteroneBase).toList();
  if (testBases.isEmpty) return null;

  const calibrationFactor = 1.5;
  final clearanceDlPerDay =
      22000 * math.pow(weightKg / 80, 0.75).toDouble();

  final crossCompounds = <CrossReactiveCompound>[];
  for (final c in runs) {
    if (!c.substance.isTestosteroneBase) {
      final factor = crossReactivity[c.substance.id] ?? 0;
      if (factor >= 0.04) {
        crossCompounds.add(CrossReactiveCompound(
          name: c.substance.shortName,
          factor: factor,
          level: factor >= 0.5
              ? CrossLevel.veryHigh
              : factor >= 0.15
                  ? CrossLevel.moderate
                  : CrossLevel.mild,
        ));
      }
    }
  }

  final real = <int>[];
  final minBand = <int>[];
  final maxBand = <int>[];
  final withCross = <int>[];

  for (final t in times) {
    var realRelease = 0.0;
    var crossRelease = 0.0;

    for (final comp in runs) {
      final isTest = comp.substance.isTestosteroneBase;
      final crossFactor =
          isTest ? 0.0 : (crossReactivity[comp.substance.id] ?? 0.0);
      if (!isTest && crossFactor <= 0) continue;

      var compRelease = 0.0;
      for (var i = 0; i < comp.schedule.length; i++) {
        final doseDay = comp.schedule[i];
        if (doseDay > t) break;
        final dt = t - doseDay;
        if (dt > comp.effectiveHalfLife * 16 + 5) continue;
        final dose = i == 0 && comp.frontload ? comp.doseMg * 2 : comp.doseMg;
        compRelease += calculateDailyRelease(comp.substance, dose, dt, route);
      }

      if (isTest) {
        realRelease += compRelease;
      } else {
        crossRelease += compRelease * crossFactor;
      }
    }

    final realNgDl = ((realRelease * 1e6) / clearanceDlPerDay) *
        calibrationFactor *
        sensitivityFactor;
    final ecliaNgDl = (((realRelease + crossRelease) * 1e6) /
            clearanceDlPerDay) *
        calibrationFactor *
        sensitivityFactor;

    real.add(_jsRound(realNgDl));
    minBand.add(_jsRound(realNgDl * 0.8));
    maxBand.add(_jsRound(realNgDl * 1.2));
    withCross.add(_jsRound(ecliaNgDl));
  }

  final minStartW = testBases.map((c) => c.startWeek).reduce(math.min);
  final maxEndW = testBases.map((c) => c.endWeek).reduce(math.max);
  final ssStartDay =
      (minStartW - 1 + math.max(0.0, (maxEndW - minStartW + 1) * 0.5)) * 7;
  final ssEndDay = maxEndW * 7;

  final ssReal = <int>[];
  final ssEclia = <int>[];
  for (var i = 0; i < times.length; i++) {
    final d = times[i];
    if (d >= ssStartDay && d <= ssEndDay) {
      ssReal.add(real[i]);
      ssEclia.add(withCross[i]);
    }
  }

  int maxOf(List<int> v) => v.isEmpty ? 0 : v.reduce(math.max);
  int minOf(List<int> v) => v.isEmpty ? 0 : v.reduce(math.min);
  int avgOf(List<int> v, int fallback) => v.isEmpty
      ? fallback
      : _jsRound(v.fold<int>(0, (a, b) => a + b) / v.length);

  final peakReal = maxOf(real);
  final peakCross = maxOf(withCross);
  final stableAverage = avgOf(ssReal, peakReal);
  final stableTrough = minOf(ssReal);
  final averageCross = avgOf(ssEclia, peakCross);
  final troughCross = minOf(ssEclia);
  final crossDiffPeak = math.max(0, peakCross - peakReal);
  final crossDiffAverage = math.max(0, averageCross - stableAverage);
  final crossDiffPct = stableAverage > 0
      ? _jsRound((crossDiffAverage / stableAverage) * 100)
      : 0;
  final hasCross = crossDiffPeak >= 15 || crossDiffAverage >= 15;
  final stablePeak = ssReal.isNotEmpty ? maxOf(ssReal) : peakReal;

  return SerumTestosterone(
    real: real,
    min: minBand,
    max: maxBand,
    withCrossReactivity: withCross,
    sensitivityPct: sensitivityPct,
    peak: peakReal,
    stablePeak: stablePeak,
    stableTrough: stableTrough,
    stableAverage: stableAverage,
    oscillationPct: stablePeak > 0
        ? _jsRound(((stablePeak - stableTrough) / stablePeak) * 100)
        : 0,
    peakCross: peakCross,
    averageCross: averageCross,
    troughCross: troughCross,
    crossDiffPeak: crossDiffPeak,
    crossDiffAverage: crossDiffAverage,
    crossDiffPct: crossDiffPct,
    hasCrossReactivity: hasCross,
    crossCompounds: crossCompounds,
  );
}

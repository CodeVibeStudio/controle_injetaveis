import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:controle_injetaveis/features/cycle_planner/models/catalog.dart';
import 'package:controle_injetaveis/features/cycle_planner/models/cycle_plan.dart';
import 'package:controle_injetaveis/features/cycle_planner/models/simulation_result.dart';
import 'package:controle_injetaveis/features/cycle_planner/services/cycle_simulator.dart';

/// Valores de referência gerados executando `cycle_simulator_engine.js`
/// (Node) com o mesmo catálogo.
void main() {
  late Catalog catalog;

  setUpAll(() {
    final raw =
        File('assets/cycle_planner/compound_catalog.json').readAsStringSync();
    catalog = Catalog.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  });

  List<int> barScores(SimulationResult r) =>
      r.heuristic.bars.map((b) => b.score).toList();

  test('A: Cipionato 200 mg 2x/sem, 12 sem, 80 kg, IM (relatório real)', () {
    final result = simulateCycle(
      CyclePlan(
        sex: Sex.male,
        route: InjectionRoute.im,
        weightKg: 80,
        startDate: DateTime(2026, 12, 21),
        items: <CycleItem>[
          CycleItem(
            compoundId: 'test-cipionato',
            doseMg: 200,
            frequencyId: '2x_week',
            startWeek: 1,
            endWeek: 12,
          ),
        ],
      ),
      catalog,
    )!;

    expect(result.heuristic.total, 48);
    expect(result.heuristic.level, RiskLevel.moderate);
    expect(barScores(result), <int>[26, 0, 14, 2, 6]);
    expect(result.summary.totalInjections, 24);
    expect(result.summary.peakWeeklyDose, 400);
    expect(result.summary.weeklyDosePerKg, 5);
    expect(result.summary.peakTotalMg, 406.5);
    expect(result.summary.daysUntilTpc, 112);
    expect(result.summary.tpcType, TpcType.longInjectable);
    expect(result.summary.tpcStartDate, DateTime(2027, 4, 12));
    expect(result.summary.cycleOscillationPct, 8);
    expect(result.chart.timesDays.length, 561);
    expect(result.serum!.peak, 2784);
    expect(result.serum!.stableAverage, 2716);
    expect(result.serum!.stableTrough, 2571);
  });

  test('B: Enantato 175 + Masteron Prop 100 EOD (frontload), SC, +10%', () {
    final result = simulateCycle(
      CyclePlan(
        sex: Sex.male,
        route: InjectionRoute.sc,
        weightKg: 80,
        sensitivityPct: 10,
        startDate: DateTime(2026, 12, 21),
        items: <CycleItem>[
          CycleItem(
            compoundId: 'test-enantato',
            doseMg: 175,
            frequencyId: '2x_week',
            startWeek: 1,
            endWeek: 10,
          ),
          CycleItem(
            compoundId: 'masteron-prop',
            doseMg: 100,
            frequencyId: 'eod',
            startWeek: 1,
            endWeek: 10,
            frontload: true,
          ),
        ],
      ),
      catalog,
    )!;

    expect(result.heuristic.total, 48);
    expect(barScores(result), <int>[27, 0, 8, 7, 6]);
    expect(result.summary.totalInjections, 55);
    expect(result.summary.peakWeeklyDose, 700);
    expect(result.summary.weeklyDosePerKg, 8.75);
    expect(result.summary.peakTotalMg, 556.3);
    expect(result.summary.daysUntilTpc, 106);
    expect(result.summary.cycleOscillationPct, 17);
    expect(result.compounds[0].effectiveHalfLife, 8.77);
    expect(result.compounds[1].effectiveHalfLife, 1.22);
    expect(result.serum!.peak, 2796);
    expect(result.serum!.stableAverage, 2643);
    expect(result.serum!.stableTrough, 2350);
    expect(result.serum!.averageCross, 2767);
  });

  test('C: modo feminino, oral diário 56 doses, sem testosterona sérica', () {
    final result = simulateCycle(
      CyclePlan(
        sex: Sex.female,
        route: InjectionRoute.im,
        weightKg: 60,
        startDate: DateTime(2027, 1, 4),
        items: <CycleItem>[
          CycleItem(
            compoundId: 'oxandrolona',
            doseMg: 10,
            frequencyId: 'ed',
            startWeek: 1,
            endWeek: 8,
          ),
        ],
      ),
      catalog,
    )!;

    expect(result.heuristic.total, 21);
    expect(result.heuristic.level, RiskLevel.low);
    expect(barScores(result), <int>[13, 4, 0, 0, 4]);
    expect(result.summary.totalOralDoses, 56);
    expect(result.summary.totalInjections, 0);
    expect(result.summary.daysUntilTpc, 58);
    expect(result.summary.tpcType, TpcType.oral);
    expect(result.serum, isNull);
  });

  test('sem itens válidos retorna null', () {
    final result = simulateCycle(
      CyclePlan(
        sex: Sex.male,
        route: InjectionRoute.im,
        weightKg: 80,
        startDate: DateTime(2026, 12, 21),
        items: <CycleItem>[
          CycleItem(
            compoundId: 'test-cipionato',
            doseMg: 0,
            frequencyId: '2x_week',
            startWeek: 1,
            endWeek: 12,
          ),
        ],
      ),
      catalog,
    );
    expect(result, isNull);
  });

  test('3x/semana usa Seg/Qua/Sex (catálogo corrigido)', () {
    final result = simulateCycle(
      CyclePlan(
        sex: Sex.male,
        route: InjectionRoute.im,
        weightKg: 80,
        startDate: DateTime(2026, 12, 21),
        items: <CycleItem>[
          CycleItem(
            compoundId: 'test-cipionato',
            doseMg: 100,
            frequencyId: '3x_week',
            startWeek: 1,
            endWeek: 4,
          ),
        ],
      ),
      catalog,
    )!;
    expect(result.compounds.first.applications, 12);
  });
}

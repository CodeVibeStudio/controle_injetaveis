/// Motor farmacocinético (Bateman, 1 compartimento). Dart puro.
/// Port fiel de `cycle_simulator_engine.js`.
library;

import 'dart:math' as math;

import '../models/catalog.dart';
import '../models/cycle_plan.dart';

const double subqKaMultiplier = 0.45;
const double subqHalfLifeMultiplier = 1.22;

/// Dias (a partir do dia 0) de cada aplicação de um composto.
List<double> generateDoseSchedule(
  int startWeek,
  int endWeek,
  Frequency frequency,
) {
  final startDay = math.max(0, (startWeek - 1) * 7);
  final endDay = math.max(startDay, endWeek * 7);
  final schedule = <double>[];
  final weekDays = frequency.weekDays;

  if (weekDays != null && weekDays.isNotEmpty) {
    for (var week = startWeek - 1; week < endWeek; week++) {
      for (final weekDay in weekDays) {
        final day = week * 7 + weekDay;
        if (day < endDay) schedule.add(day);
      }
    }
  } else {
    final interval = frequency.intervalDays > 0 ? frequency.intervalDays : 7.0;
    for (double day = startDay.toDouble();
        day < endDay - 0.001;
        day += interval) {
      schedule.add(double.parse(day.toStringAsFixed(3)));
    }
  }
  return schedule;
}

/// Quantidade (mg modelados) de uma dose única após [elapsedDays].
double batemanAmount({
  required double doseMg,
  required double elapsedDays,
  required double halfLifeDays,
  required double ka,
  required double esterWeight,
}) {
  if (elapsedDays < 0) return 0;
  final ke = math.ln2 / math.max(0.05, halfLifeDays);
  final activeDose = doseMg * (esterWeight > 0 ? esterWeight : 1.0);

  double value;
  if ((ka - ke).abs() < 1e-4) {
    value = activeDose * ke * elapsedDays * math.exp(-ke * elapsedDays);
  } else {
    value = activeDose *
        (ka / (ka - ke)) *
        (math.exp(-ke * elapsedDays) - math.exp(-ka * elapsedDays));
  }
  return value > 1e-6 ? value : 0;
}

/// Exposição ativa (mg) após uma dose única; aplica modificadores SC.
double calculateCompoundExposure(
  Compound compound,
  double doseMg,
  double elapsedDays,
  InjectionRoute route,
) {
  if (elapsedDays < 0) return 0;
  final isSubq = route == InjectionRoute.sc && compound.isIm;
  final kaMult = isSubq ? subqKaMultiplier : 1.0;
  final hlMult = isSubq ? subqHalfLifeMultiplier : 1.0;

  if (compound.multiEsters.isNotEmpty) {
    var total = 0.0;
    for (final ester in compound.multiEsters) {
      total += batemanAmount(
        doseMg: doseMg * ester.fraction,
        elapsedDays: elapsedDays,
        halfLifeDays: ester.halfLifeDays * hlMult,
        ka: ester.ka * kaMult,
        esterWeight: ester.esterWeight,
      );
    }
    return total;
  }

  return batemanAmount(
    doseMg: doseMg,
    elapsedDays: elapsedDays,
    halfLifeDays: compound.halfLifeDays * hlMult,
    ka: compound.effectiveKa * kaMult,
    esterWeight: compound.effectiveEsterWeight,
  );
}

/// Taxa diária de liberação (mg/dia) usada na estimativa sérica (ng/dL).
double calculateDailyRelease(
  Compound compound,
  double doseMg,
  double elapsedDays,
  InjectionRoute route,
) {
  if (elapsedDays < 0) return 0;
  final isSubq = route == InjectionRoute.sc && compound.isIm;
  final kaMult = isSubq ? subqKaMultiplier : 1.0;
  final hlMult = isSubq ? subqHalfLifeMultiplier : 1.0;

  if (compound.multiEsters.isNotEmpty) {
    var total = 0.0;
    for (final ester in compound.multiEsters) {
      final effHalfLife = ester.halfLifeDays * hlMult;
      final ke = math.ln2 / math.max(0.05, effHalfLife);
      total += ke *
          batemanAmount(
            doseMg: doseMg * ester.fraction,
            elapsedDays: elapsedDays,
            halfLifeDays: effHalfLife,
            ka: ester.ka * kaMult,
            esterWeight: ester.esterWeight,
          );
    }
    return total;
  }

  final effHalfLife = compound.halfLifeDays * hlMult;
  final ke = math.ln2 / math.max(0.05, effHalfLife);
  return ke *
      batemanAmount(
        doseMg: doseMg,
        elapsedDays: elapsedDays,
        halfLifeDays: effHalfLife,
        ka: compound.effectiveKa * kaMult,
        esterWeight: compound.effectiveEsterWeight,
      );
}

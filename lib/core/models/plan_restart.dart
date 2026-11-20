import 'package:dropit/core/models/daily_plan_taper.dart';

/// How many recent days a Plan restart looks back over.
const planRestartDays = 7;

/// The target a Plan restart starts the fresh taper from (see **Plan
/// restart** in GLOSSARY.md and docs/adr/0004): the average Smoking events
/// per day over the days in [lastDays] (the last [planRestartDays] days,
/// not counting today) that had a Daily plan, rounded up, capped at
/// [baseline] and never below the [goal]. Without any such day it is
/// [baseline].
int planRestartTarget({
  required List<RecentDay> lastDays,
  required int baseline,
  Goal goal = const Goal.quit(),
}) {
  final planned = [
    for (final day in lastDays.take(planRestartDays))
      if (day.hasDailyPlan) day.smoked,
  ];
  final total = planned.fold(0, (sum, smoked) => sum + smoked);
  final average = planned.isEmpty ? baseline : (total / planned.length).ceil();
  final capped = average > baseline ? baseline : average;
  return capped < goal.cigarettesPerDay ? goal.cigarettesPerDay : capped;
}

/// One of the last [planRestartDays] days as a Plan restart sees it: its
/// Daily plan's [target] (null without one) and how many Smoking events
/// fell on it.
class RecentDay {
  const RecentDay({required this.target, required this.smoked});

  final int? target;
  final int smoked;

  bool get hasDailyPlan => target != null;

  /// A Lapse day: smoking on a zero-target Daily plan.
  bool get isLapseDay => target == 0 && smoked > 0;
}

/// How many Lapse days in the last [planRestartDays] make the app suggest a
/// Plan restart (docs/adr/0004).
const planRestartLapseDays = 3;

/// Whether to suggest a Plan restart. [lastDays] are the last
/// [planRestartDays] days, today first: today's Daily plan is zero-target
/// and at least [planRestartLapseDays] of them are Lapse days.
bool suggestsPlanRestart(List<RecentDay> lastDays) =>
    lastDays.isNotEmpty &&
    lastDays.first.target == 0 &&
    lastDays.take(planRestartDays).where((d) => d.isLapseDay).length >=
        planRestartLapseDays;

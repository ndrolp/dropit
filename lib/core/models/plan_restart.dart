import 'package:dropit/core/models/daily_plan_taper.dart';

/// How many recent days a Plan restart looks back over.
const planRestartDays = 7;

/// The target a Plan restart starts the fresh taper from (see **Plan
/// restart** in GLOSSARY.md and docs/adr/0004): the average Smoking events
/// per day over [smokedPerDay], one count per day of the last
/// [planRestartDays] days, rounded up, capped at [baseline] and never
/// below the [goal].
int planRestartTarget({
  required List<int> smokedPerDay,
  required int baseline,
  Goal goal = const Goal.quit(),
}) {
  final total = smokedPerDay.fold(0, (sum, smoked) => sum + smoked);
  final average = (total / planRestartDays).ceil();
  final capped = average > baseline ? baseline : average;
  return capped < goal.cigarettesPerDay ? goal.cigarettesPerDay : capped;
}

/// One of the last [planRestartDays] days as the Plan restart suggestion
/// sees it: its Daily plan's [target] (null without one) and how many
/// Smoking events fell on it.
class RecentDay {
  const RecentDay({required this.target, required this.smoked});

  final int? target;
  final int smoked;

  /// Smoking on a zero-target Daily plan.
  bool get isLapse => target == 0 && smoked > 0;
}

/// How many lapse days in the last [planRestartDays] make the app suggest a
/// Plan restart (docs/adr/0004).
const planRestartLapseDays = 3;

/// Whether to suggest a Plan restart. [lastDays] are the last
/// [planRestartDays] days, today first: today's Daily plan is zero-target
/// and at least [planRestartLapseDays] of them are lapse days.
bool suggestsPlanRestart(List<RecentDay> lastDays) =>
    lastDays.isNotEmpty &&
    lastDays.first.target == 0 &&
    lastDays.take(planRestartDays).where((d) => d.isLapse).length >=
        planRestartLapseDays;

/// How many On-target days in a row the user needs before the Daily plan
/// target steps down (see **Taper pace** in GLOSSARY.md).
enum TaperPace {
  gentle(5),
  normal(3),
  fast(1);

  const TaperPace(this.onTargetDaysPerStep);

  final int onTargetDaysPerStep;

  /// The stored [name], or [normal] when missing or unknown.
  static TaperPace fromName(String? name) =>
      values.firstWhere((pace) => pace.name == name, orElse: () => normal);
}

/// An earlier Daily plan as the taper sees it: its stored target and how
/// many Smoking events (planned and unplanned) fell on its day, and
/// whether the day is fully resolved (no open Pending confirmations).
class PreviousDailyPlan {
  const PreviousDailyPlan({
    required this.target,
    required this.smoked,
    this.resolved = true,
  });

  final int target;
  final int smoked;
  final bool resolved;

  bool get _onTarget => smoked <= target;
}

/// The target for the next Daily plan (see **Daily plan** in GLOSSARY.md).
/// [previousPlans] are the earlier Daily plans, most recent first. The
/// latest stored target steps down after [pace]'s On-target days in a row
/// at it, and otherwise holds (docs/adr/0004). Without an earlier plan the step is taken from
/// Baseline.
int taperedTarget({
  required int baseline,
  required int? fagerstromScore,
  List<PreviousDailyPlan> previousPlans = const [],
  TaperPace pace = TaperPace.normal,
}) {
  if (previousPlans.isEmpty) return _stepDown(baseline, fagerstromScore);
  final target = previousPlans.first.target.clamp(0, 100);
  var run = 0;
  for (final plan in previousPlans) {
    if (plan.target != previousPlans.first.target) break;
    if (!plan.resolved) continue;
    if (!plan._onTarget) break;
    run++;
  }
  return run >= pace.onTargetDaysPerStep
      ? _stepDown(target, fagerstromScore)
      : target;
}

int _stepDown(int target, int? fagerstromScore) {
  final step = _step(fagerstromScore);
  return (target - step).clamp(0, target < 0 ? 0 : target);
}

int _step(int? fagerstromScore) => switch (fagerstromScore) {
  null => 1,
  <= 2 => 3,
  <= 5 => 2,
  _ => 1,
};

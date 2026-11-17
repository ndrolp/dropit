/// An earlier Daily plan as the taper sees it: its target and how many
/// Smoking events (planned and unplanned) fell on its day.
class PreviousDailyPlan {
  const PreviousDailyPlan({required this.target, required this.smoked});

  final int target;
  final int smoked;
}

/// The target for the next Daily plan (see **Daily plan** in GLOSSARY.md).
int taperedTarget({
  required int baseline,
  required int? fagerstromScore,
  required List<PreviousDailyPlan> previousPlans,
}) {
  if (previousPlans.isEmpty) return _stepDown(baseline, fagerstromScore);
  // Walk the history so a stored target above the taper never raises it: a
  // recovery plan lifts a zero target to its slot count, and older plans
  // were not built by this rule.
  var effective = previousPlans.first.target.clamp(0, 100);
  for (var i = 1; i < previousPlans.length; i++) {
    final expected = _next(effective, previousPlans[i - 1], fagerstromScore);
    effective = expected == 0 ? 0 : previousPlans[i].target.clamp(0, effective);
  }
  return _next(effective, previousPlans.last, fagerstromScore);
}

int _next(int effective, PreviousDailyPlan plan, int? fagerstromScore) =>
    plan.smoked > plan.target
    ? effective
    : _stepDown(effective, fagerstromScore);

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

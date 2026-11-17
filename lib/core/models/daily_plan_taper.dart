/// The previous Daily plan as the taper sees it: its stored target and how
/// many Smoking events (planned and unplanned) fell on its day.
class PreviousDailyPlan {
  const PreviousDailyPlan({required this.target, required this.smoked});

  final int target;
  final int smoked;
}

/// The target for the next Daily plan (see **Daily plan** in GLOSSARY.md):
/// the previous Daily plan's stored target minus a step, held when the user
/// went over it. Stored targets never rise (a Recovery allowance leaves the
/// target at zero), so only the previous plan matters; without one the
/// step is taken from Baseline.
int taperedTarget({
  required int baseline,
  required int? fagerstromScore,
  PreviousDailyPlan? previousPlan,
}) {
  if (previousPlan == null) return _stepDown(baseline, fagerstromScore);
  final target = previousPlan.target.clamp(0, 100);
  return previousPlan.smoked > target
      ? target
      : _stepDown(target, fagerstromScore);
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

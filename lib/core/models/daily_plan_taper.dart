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

/// Where the taper is heading (see **Goal** in GLOSSARY.md): Quit, a zero
/// target, or Reduce to [cigarettesPerDay]. The Daily plan target never
/// tapers below it.
class Goal {
  const Goal.quit() : cigarettesPerDay = 0;

  const Goal.reduceTo(this.cigarettesPerDay)
    : assert(cigarettesPerDay > 0, 'Reduce to 0 is Quit');

  /// The stored N; zero, negative or missing reads as Quit.
  factory Goal.fromCigarettes(int? cigarettesPerDay) =>
      cigarettesPerDay == null || cigarettesPerDay <= 0
      ? const Goal.quit()
      : Goal.reduceTo(cigarettesPerDay);

  /// The lowest target the taper reaches; zero for Quit.
  final int cigarettesPerDay;

  bool get isQuit => cigarettesPerDay == 0;

  @override
  bool operator ==(Object other) =>
      other is Goal && other.cigarettesPerDay == cigarettesPerDay;

  @override
  int get hashCode => cigarettesPerDay.hashCode;

  @override
  String toString() =>
      isQuit ? 'Goal.quit' : 'Goal.reduceTo($cigarettesPerDay)';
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
/// at it, and otherwise holds (docs/adr/0004). Without an earlier plan the
/// step is taken from Baseline. A step never goes below the [goal], and
/// never raises a target already under it.
int taperedTarget({
  required int baseline,
  required int? fagerstromScore,
  List<PreviousDailyPlan> previousPlans = const [],
  TaperPace pace = TaperPace.normal,
  Goal goal = const Goal.quit(),
}) {
  if (previousPlans.isEmpty) return _stepDown(baseline, fagerstromScore, goal);
  final target = previousPlans.first.target.clamp(0, 100);
  var run = 0;
  for (final plan in previousPlans) {
    if (plan.target != previousPlans.first.target) break;
    if (!plan.resolved) continue;
    if (!plan._onTarget) break;
    run++;
  }
  return run >= pace.onTargetDaysPerStep
      ? _stepDown(target, fagerstromScore, goal)
      : target;
}

int _stepDown(int target, int? fagerstromScore, Goal goal) {
  final current = target < 0 ? 0 : target;
  final floor = goal.cigarettesPerDay.clamp(0, current);
  return (current - _step(fagerstromScore)).clamp(floor, current);
}

int _step(int? fagerstromScore) => switch (fagerstromScore) {
  null => 1,
  <= 2 => 3,
  <= 5 => 2,
  _ => 1,
};

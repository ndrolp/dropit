/// How many On-target days in a row the user needs before the Daily plan
/// target steps down (see **Taper pace** in GLOSSARY.md).
enum TaperPace {
  gentle(5),
  normal(3),
  fast(1);

  const TaperPace(this.onTargetDaysPerStep);

  final int onTargetDaysPerStep;

  /// The pace until the user picks one, and for a missing or unknown
  /// stored name.
  static const byDefault = normal;

  /// The stored [name], or [byDefault] when missing or unknown.
  static TaperPace fromName(String? name) =>
      values.firstWhere((pace) => pace.name == name, orElse: () => byDefault);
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
/// many Smoking events (planned and unplanned) fell on its day, whether
/// the day is fully resolved (no open Pending confirmations), and whether a
/// Plan restart began on it.
class PreviousDailyPlan {
  const PreviousDailyPlan({
    required this.target,
    required this.smoked,
    this.resolved = true,
    this.restarted = false,
  });

  final int target;
  final int smoked;
  final bool resolved;
  final bool restarted;

  bool get _onTarget => smoked <= target;
}

/// The earlier Daily plans that can be part of the current On-target run,
/// from [plans] most recent first: those at the latest stored target, back
/// to and including the one a Plan restart began (a restart starts a fresh
/// run even at the same target). Days with no Daily plan are simply absent,
/// so they pause the run. [targetOf] and [restartedOf] read a plan.
Iterable<T> plansInCurrentRun<T>(
  Iterable<T> plans, {
  required int Function(T plan) targetOf,
  required bool Function(T plan) restartedOf,
}) sync* {
  if (plans.isEmpty) return;
  final latest = targetOf(plans.first);
  for (final plan in plans) {
    if (targetOf(plan) != latest) return;
    yield plan;
    if (restartedOf(plan)) return;
  }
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
  for (final plan in plansInCurrentRun(
    previousPlans,
    targetOf: (p) => p.target,
    restartedOf: (p) => p.restarted,
  )) {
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
  final lowest = goal.cigarettesPerDay.clamp(0, current);
  return (current - _step(fagerstromScore)).clamp(lowest, current);
}

int _step(int? fagerstromScore) => switch (fagerstromScore) {
  null => 1,
  <= 2 => 3,
  <= 5 => 2,
  _ => 1,
};

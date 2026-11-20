import 'package:dropit/core/models/daily_plan_taper.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';

/// One calendar day of the user's smoking record (see GLOSSARY.md).
class DailySmokingRecord {
  const DailySmokingRecord({
    required this.date,
    required this.planned,
    required this.plannedSmoked,
    required this.unplannedSmoked,
    required this.missed,
    required this.pendingConfirmation,
    this.hasPlan = false,
    this.scheduled = 0,
    this.avoided = 0,
  });

  final DateTime date;

  /// Whether the user had a Daily plan that day. Days without one are not
  /// tracked: never Smoke-free days, never Savings.
  final bool hasPlan;

  /// Planned cigarettes on the Daily plan, whatever its target.
  final int planned;
  final int plannedSmoked;
  final int unplannedSmoked;

  /// Skipped Planned cigarettes.
  final int missed;
  final int pendingConfirmation;

  /// Planned cigarettes still Scheduled.
  final int scheduled;

  /// Cigarettes not smoked compared to Baseline; only finished, fully
  /// resolved days count, never below zero. Savings = avoided × price.
  final int avoided;

  int get actualSmoked => plannedSmoked + unplannedSmoked;

  /// A tracked day with every Planned cigarette resolved.
  bool get fullyResolved =>
      hasPlan && scheduled == 0 && pendingConfirmation == 0;

  /// A fully resolved day with zero Smoking events.
  bool get smokeFree => fullyResolved && actualSmoked == 0;
  int get confirmedPlanned => planned - pendingConfirmation;
  int get adherencePercent => confirmedPlanned == 0
      ? 0
      : (plannedSmoked / confirmedPlanned * 100).round();
}

/// The single source of Savings, Smoke-free since, Smoke-free days and
/// Days at Goal, built from the whole history at one instant.
class ProgressLedger {
  ProgressLedger._({
    required this.today,
    required this.pricePerCigarette,
    required this.goal,
    required this.smokeFreeSince,
    required this._days,
  });

  /// Start of the current calendar day.
  final DateTime today;
  final double pricePerCigarette;

  /// The user's Goal.
  final Goal goal;

  /// When the user last smoked, but only while on a zero-target Daily plan
  /// with the Quit Goal; null otherwise. Health milestones are measured
  /// from it.
  final DateTime? smokeFreeSince;

  /// Every day from the first Daily plan to [today], in order.
  final Map<DateTime, DailySmokingRecord> _days;

  DailySmokingRecord day(DateTime date) {
    final key = _dayOf(date);
    return _days[key] ?? _untracked(key);
  }

  /// The [count] days ending today, oldest first.
  List<DailySmokingRecord> lastDays(int count) => [
    for (var back = count - 1; back >= 0; back--)
      day(today.subtract(Duration(days: back))),
  ];

  /// Cigarettes avoided compared to Baseline, from [from] (inclusive).
  int avoided({DateTime? from}) => _days.values
      .where((d) => from == null || !d.date.isBefore(_dayOf(from)))
      .fold(0, (total, d) => total + d.avoided);

  double savings({DateTime? from}) => avoided(from: from) * pricePerCigarette;

  /// Finished, fully resolved days whose Smoking events are at or under
  /// the [goal]'s N (see **Day at Goal** in GLOSSARY.md). Today is left
  /// out until it is over, as it can still go over.
  int get daysAtGoal => _days.values
      .where(
        (d) =>
            d.date.isBefore(today) &&
            d.fullyResolved &&
            d.actualSmoked <= goal.cigarettesPerDay,
      )
      .length;

  /// Consecutive Smoke-free days ending at the most recent one. Today, while
  /// in progress and without a smoke, neither extends nor breaks it.
  int get currentStreak {
    var streak = 0;
    for (final d in _days.values.toList().reversed) {
      if (d.date == today && !d.fullyResolved && d.actualSmoked == 0) continue;
      if (!d.smokeFree) break;
      streak++;
    }
    return streak;
  }

  /// The earliest tracked day passing [test].
  DateTime? firstDay(bool Function(DailySmokingRecord) test) =>
      _days.values.where(test).firstOrNull?.date;

  /// The longest run of consecutive days passing [test], and its last day.
  (int, DateTime?) longestStreak(bool Function(DailySmokingRecord) test) {
    var best = 0;
    DateTime? bestEnd;
    var run = 0;
    for (final d in _days.values) {
      run = test(d) ? run + 1 : 0;
      if (run > best) {
        best = run;
        bestEnd = d.date;
      }
    }
    return (best, bestEnd);
  }
}

ProgressLedger buildProgressLedger({
  required DateTime now,
  required List<DailyPlanData> plans,
  required List<PlannedCigaretteData> plannedCigarettes,
  required List<SmokingEventData> smokingEvents,
  required UserProfileData? profile,
}) {
  final today = _dayOf(now);
  final baseline = profile?.cigarettesPerDay ?? 0;
  final goal = Goal.fromCigarettes(profile?.goalCigarettes);
  final tracked = [
    for (final plan in plans)
      if (!_dayOf(plan.date).isAfter(today)) plan,
  ]..sort((a, b) => a.date.compareTo(b.date));

  final planDay = {for (final plan in tracked) plan.id: _dayOf(plan.date)};
  final counts = <DateTime, _Counts>{};
  _Counts at(DateTime day) => counts[day] ??= _Counts();
  for (final plan in tracked) {
    at(_dayOf(plan.date)).hasPlan = true;
  }
  for (final c in plannedCigarettes) {
    final day = planDay[c.planId];
    if (day == null) continue;
    final n = at(day)..planned += 1;
    switch (c.status) {
      case CigaretteStatus.smoked:
        n.plannedSmoked++;
      case CigaretteStatus.skipped:
        n.missed++;
      case CigaretteStatus.pendingConfirmation:
        n.pendingConfirmation++;
      case CigaretteStatus.scheduled:
        n.scheduled++;
    }
  }
  for (final e in smokingEvents) {
    if (!e.planned) at(_dayOf(e.timestamp)).unplannedSmoked++;
  }

  final days = <DateTime, DailySmokingRecord>{};
  if (tracked.isNotEmpty) {
    for (
      var day = _dayOf(tracked.first.date);
      !day.isAfter(today);
      day = DateTime(day.year, day.month, day.day + 1)
    ) {
      days[day] = (counts[day] ?? _Counts()).toRecord(day, today, baseline);
    }
  }

  return ProgressLedger._(
    today: today,
    pricePerCigarette: profile == null || profile.cigarettesPerPack == 0
        ? 0
        : profile.pricePerPack / profile.cigarettesPerPack,
    goal: goal,
    // A Reduce Goal has no zero-target plan to measure health from.
    smokeFreeSince: goal.isQuit
        ? _smokeFreeSince(tracked, smokingEvents)
        : null,
    days: days,
  );
}

Future<ProgressLedger> loadProgressLedger(AppDatabase db, DateTime now) async =>
    buildProgressLedger(
      now: now,
      plans: await db.dailyPlanDao.getAllDailyPlans(),
      plannedCigarettes: await db.plannedCigaretteDao.getAllPlannedCigarettes(),
      smokingEvents: await db.smokingEventDao.getAllSmokingEvents(),
      profile: await db.userProfileDao.getLastUserProfile(),
    );

/// The last smoke, once the most recent Daily plan has a zero target; if the
/// user never smoked, the start of the current run of zero-target plans.
DateTime? _smokeFreeSince(
  List<DailyPlanData> plansByDate,
  List<SmokingEventData> smokingEvents,
) {
  if (plansByDate.isEmpty || plansByDate.last.targetCigarettes != 0) {
    return null;
  }
  final lastSmoke = smokingEvents.fold<DateTime?>(
    null,
    (latest, e) =>
        latest == null || e.timestamp.isAfter(latest) ? e.timestamp : latest,
  );
  if (lastSmoke != null) return lastSmoke;
  var start = plansByDate.last.date;
  for (final plan in plansByDate.reversed) {
    if (plan.targetCigarettes != 0) break;
    start = plan.date;
  }
  return _dayOf(start);
}

class _Counts {
  bool hasPlan = false;
  int planned = 0;
  int plannedSmoked = 0;
  int unplannedSmoked = 0;
  int missed = 0;
  int pendingConfirmation = 0;
  int scheduled = 0;

  DailySmokingRecord toRecord(DateTime day, DateTime today, int baseline) {
    final smoked = plannedSmoked + unplannedSmoked;
    return DailySmokingRecord(
      date: day,
      hasPlan: hasPlan,
      planned: planned,
      plannedSmoked: plannedSmoked,
      unplannedSmoked: unplannedSmoked,
      missed: missed,
      pendingConfirmation: pendingConfirmation,
      scheduled: scheduled,
      // Unconfirmed cigarettes are unknown, so the day earns nothing until
      // every Planned cigarette is resolved.
      avoided:
          hasPlan &&
              day.isBefore(today) &&
              scheduled == 0 &&
              pendingConfirmation == 0
          ? (baseline - smoked).clamp(0, baseline)
          : 0,
    );
  }
}

DailySmokingRecord _untracked(DateTime day) => DailySmokingRecord(
  date: day,
  planned: 0,
  plannedSmoked: 0,
  unplannedSmoked: 0,
  missed: 0,
  pendingConfirmation: 0,
);

DateTime _dayOf(DateTime value) => DateTime(value.year, value.month, value.day);

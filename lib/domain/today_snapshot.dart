import 'package:dropit/core/models/plan_restart.dart';
import 'package:dropit/core/models/recovery_allowance.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';

/// Everything the Today and Plan screens show about the current day, read
/// at one instant. Immutable and read-only: run [SmokingTracker.startDay]
/// first so today's Daily plan exists and earlier days are closed.
class TodaySnapshot {
  const TodaySnapshot({
    required this.now,
    required this.plan,
    required this.cigarettes,
    required this.unplannedSmokes,
    required this.pendingConfirmations,
    required this.profile,
    this.suggestsPlanRestart = false,
    this.restartTarget,
  });

  final DateTime now;

  /// Null only before onboarding has produced a plan.
  final DailyPlanData? plan;

  /// Today's Planned cigarettes, earliest first.
  final List<PlannedCigaretteData> cigarettes;

  /// Today's Unplanned smokes, earliest first.
  final List<SmokingEventData> unplannedSmokes;

  /// Pending confirmations from earlier days.
  final int pendingConfirmations;
  final UserProfileData? profile;

  /// Whether to suggest a Plan restart: today is on a zero-target Daily
  /// plan after enough lapse days, and no restart is stored yet.
  final bool suggestsPlanRestart;

  /// Tomorrow's target when the user has started a Plan restart today;
  /// null otherwise.
  final int? restartTarget;

  /// The Daily plan's target; only the taper and the "Smoking window too
  /// short" warning use it. Progress is measured against [planned].
  int get target => plan?.targetCigarettes ?? 0;

  /// Planned cigarettes actually on today's Daily plan, which may be fewer
  /// than [target] when the Smoking window is short, or more on a Recovery
  /// allowance day.
  int get planned => cigarettes.length;

  /// Whether today's Planned cigarettes are a Recovery allowance: added to a
  /// zero-target Daily plan after a lapse (see GLOSSARY.md).
  bool get hasRecoveryAllowance =>
      plan != null && isRecoveryAllowance(target: target, planned: planned);
  int get smoked => _count(CigaretteStatus.smoked);
  int get skipped => _count(CigaretteStatus.skipped);
  int get unplanned => unplannedSmokes.length;

  /// Planned cigarettes already smoked or skipped.
  int get handled => smoked + skipped;
  int get remaining => planned - handled;
  double get progress => planned == 0 ? 0 : handled / planned;
  int get progressPercent => (progress * 100).round();

  List<PlannedCigaretteData> get scheduled => [
    for (final c in cigarettes)
      if (c.status == CigaretteStatus.scheduled) c,
  ];

  /// The Scheduled cigarette nearest to now; the plan timeline centres on it.
  PlannedCigaretteData? get nextCigarette => nearestScheduled(cigarettes, now);

  double get pricePerCigarette {
    final p = profile;
    return p == null || p.cigarettesPerPack == 0
        ? 0
        : p.pricePerPack / p.cigarettesPerPack;
  }

  String get currencyCode => profile?.currencyCode ?? 'EUR';

  int _count(CigaretteStatus status) =>
      cigarettes.where((c) => c.status == status).length;
}

Future<TodaySnapshot> loadTodaySnapshot(AppDatabase db, DateTime now) async {
  final plan = await db.dailyPlanDao.getPlanForDay(now);
  final restart = await db.dailyPlanDao.getPlanForDay(
    DateTime(now.year, now.month, now.day + 1),
  );
  return TodaySnapshot(
    now: now,
    plan: plan,
    cigarettes: plan == null
        ? const []
        : await db.plannedCigaretteDao.getForPlanId(plan.id),
    unplannedSmokes: await db.smokingEventDao.getUnplannedEventsForDate(now),
    pendingConfirmations:
        (await db.plannedCigaretteDao.getPendingConfirmations()).length,
    profile: await db.userProfileDao.getLastUserProfile(),
    restartTarget: restart?.targetCigarettes,
    suggestsPlanRestart:
        restart == null && suggestsPlanRestart(await _recentDays(db, now)),
  );
}

/// The last [planRestartDays] days, today first.
Future<List<RecentDay>> _recentDays(AppDatabase db, DateTime now) async => [
  for (var back = 0; back < planRestartDays; back++)
    RecentDay(
      target: (await db.dailyPlanDao.getPlanForDay(
        DateTime(now.year, now.month, now.day - back),
      ))?.targetCigarettes,
      smoked: await db.smokingEventDao.countOnDay(
        DateTime(now.year, now.month, now.day - back),
      ),
    ),
];

/// The Scheduled Planned cigarette nearest to [at], or null if none is left.
/// At [at] = now this is the Next cigarette (see GLOSSARY.md).
PlannedCigaretteData? nearestScheduled(
  List<PlannedCigaretteData> cigarettes,
  DateTime at,
) {
  PlannedCigaretteData? nearest;
  for (final c in cigarettes) {
    if (c.status != CigaretteStatus.scheduled) continue;
    if (nearest == null ||
        c.plannedTime.difference(at).abs() <
            nearest.plannedTime.difference(at).abs()) {
      nearest = c;
    }
  }
  return nearest;
}

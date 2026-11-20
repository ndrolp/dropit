import 'package:drift/drift.dart' as drift;
import 'package:dropit/core/models/adaptive_plan_scheduler.dart';
import 'package:dropit/core/models/daily_plan_taper.dart';
import 'package:dropit/core/models/plan_restart.dart';
import 'package:dropit/database/tables/daily_plan.dart';
import 'package:dropit/core/models/recovery_allowance.dart';
import 'package:dropit/core/models/smoking_window.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';
import 'package:dropit/domain/today_snapshot.dart';
import 'package:dropit/domain/trigger.dart';

/// Port for keeping scheduled-cigarette notifications in step with the plan.
/// Adapters: the flutter_local_notifications one in the app, a fake in tests.
abstract interface class PlanNotifications {
  Future<void> sync(AppDatabase database);
}

/// Several [PlanNotifications] kept in step together, one after another
/// (notifications and the home-screen widget in the app).
class PlanSyncs implements PlanNotifications {
  const PlanSyncs(this._all);

  final List<PlanNotifications> _all;

  @override
  Future<void> sync(AppDatabase database) async {
    for (final sync in _all) {
      await sync.sync(database);
    }
  }
}

/// A Resolution of one Planned cigarette (see GLOSSARY.md).
sealed class Resolution {
  const Resolution({this.reason});

  /// Stored as the Planned cigarette's action reason.
  final String? reason;
}

/// The cigarette was smoked. [at] defaults to now for a Scheduled cigarette
/// and to its planned time for a Pending confirmation.
final class Smoked extends Resolution {
  const Smoked({this.at, this.trigger, this.notes = '', super.reason});

  final DateTime? at;
  final Trigger? trigger;
  final String notes;
}

final class Skipped extends Resolution {
  const Skipped({super.reason});
}

/// Moves a Scheduled cigarette [minutes] later, counted from now or its
/// planned time, whichever is later.
final class Delayed extends Resolution {
  const Delayed(this.minutes, {super.reason});

  final int minutes;
}

final class Rescheduled extends Resolution {
  const Rescheduled(this.to, {super.reason});

  final DateTime to;
}

/// The Planned cigarette is missing or its status does not allow the
/// Resolution. Smoked and Skipped are final.
class ResolutionRejected implements Exception {
  const ResolutionRejected(this.cigaretteId, this.status, this.resolution);

  final int cigaretteId;

  /// Null when the Planned cigarette does not exist.
  final CigaretteStatus? status;
  final Resolution resolution;

  @override
  String toString() =>
      'ResolutionRejected: ${resolution.runtimeType} on cigarette '
      '$cigaretteId (${status?.name ?? 'missing'})';
}

/// The last cigarette time is not after the first on the same day
/// (docs/adr/0003).
class InvalidSmokingWindow implements Exception {
  const InvalidSmokingWindow(this.window);

  final SmokingWindow window;

  @override
  String toString() =>
      'InvalidSmokingWindow: ${window.firstMinute}-${window.lastMinute}';
}

final class SmokeRecorded {
  const SmokeRecorded({required this.offerRecovery});

  /// True when an unplanned smoke broke today's zero-target Daily plan and it
  /// has no Recovery allowance yet (see [SmokingTracker.addRecoveryAllowance]).
  final bool offerRecovery;
}

/// How far ahead of a smoke its Next cigarette may be and still be used up.
const quickSmokeLeeway = Duration(minutes: 30);

/// The Planned cigarette a smoke at [at] uses up: the Next cigarette (the
/// Scheduled one nearest to [at]) when its planned time has passed or is at
/// most [quickSmokeLeeway] away. Null means the smoke is an Unplanned smoke,
/// so smoking at 09:00 never uses up a 13:00 cigarette.
PlannedCigaretteData? plannedCigaretteForSmoke(
  List<PlannedCigaretteData> cigarettes,
  DateTime at,
) {
  final next = nearestScheduled(cigarettes, at);
  if (next == null || next.plannedTime.isAfter(at.add(quickSmokeLeeway))) {
    return null;
  }
  return next;
}

/// Every write to the smoking record goes through here: starting the day,
/// Resolutions of Planned cigarettes, Smoking events, Cravings and plan
/// changes. Each write runs in one transaction and resyncs notifications
/// afterwards when anything scheduled changed.
class SmokingTracker {
  SmokingTracker(
    this._db, {
    required this._notifications,
    this._clock = DateTime.now,
  });

  final AppDatabase _db;
  final PlanNotifications _notifications;
  final DateTime Function() _clock;

  /// Throws [ResolutionRejected] when the Resolution is not allowed.
  Future<void> resolve(int cigaretteId, Resolution resolution) =>
      resolveAll([cigaretteId], resolution);

  /// All-or-nothing: if any cigarette rejects the Resolution, none change.
  Future<void> resolveAll(
    Iterable<int> cigaretteIds,
    Resolution resolution,
  ) async {
    final now = _clock();
    await _db.transaction(() async {
      for (final id in cigaretteIds) {
        await _resolveOne(id, resolution, now);
      }
    });
    await _notifications.sync(_db);
  }

  Future<SmokeRecorded> recordSmoke({
    required DateTime at,
    Trigger? trigger,
    String notes = '',
  }) async {
    final todayPlan = await _db.dailyPlanDao.getPlanForDay(_clock());
    final offerRecovery =
        _sameDay(at, _clock()) &&
        todayPlan?.targetCigarettes == 0 &&
        !await _hasRecoveryAllowance(todayPlan!);
    await _db.smokingEventDao.insertSmokingEvent(
      SmokingEventCompanion(
        timestamp: drift.Value(at),
        trigger: drift.Value(trigger?.key ?? ''),
        notes: drift.Value(notes),
      ),
    );
    await _notifications.sync(_db);
    return SmokeRecorded(offerRecovery: offerRecovery);
  }

  /// A quick "Smoked now" from any entry point without a form (widget,
  /// shortcut). Uses up the Planned cigarette [plannedCigaretteForSmoke]
  /// picks, or records an Unplanned smoke when none is near.
  Future<SmokeRecorded> smokeNow({Trigger? trigger, String notes = ''}) async {
    final now = _clock();
    final plan = await _db.dailyPlanDao.getPlanForDay(now);
    final planned = plan == null
        ? null
        : plannedCigaretteForSmoke(
            await _db.plannedCigaretteDao.getForPlanId(plan.id),
            now,
          );
    if (planned == null) {
      return recordSmoke(at: now, trigger: trigger, notes: notes);
    }
    await resolve(planned.id, Smoked(at: now, trigger: trigger, notes: notes));
    return const SmokeRecorded(offerRecovery: false);
  }

  Future<void> recordCraving({
    required DateTime at,
    required int intensity,
    Trigger? trigger,
    bool resisted = false,
  }) => _db.cravingEventsDao.insertCravingEvent(
    CravingEventCompanion(
      timestamp: drift.Value(at),
      intensity: drift.Value(intensity),
      trigger: drift.Value(trigger?.key ?? ''),
      resisted: drift.Value(resisted),
    ),
  );

  /// Opens the current day: earlier Scheduled cigarettes become Pending
  /// confirmations and today's Daily plan is created if missing. Safe to
  /// call repeatedly and concurrently; run it before reading today.
  Future<void> startDay() async {
    final now = _clock();
    final marked = await _db.plannedCigaretteDao.markScheduledBeforeAsPending(
      DateTime(now.year, now.month, now.day),
    );
    final created =
        await _db.dailyPlanDao.getPlanForDay(now) == null &&
        await _createTodayPlan(now);
    if (marked > 0 || created) await _notifications.sync(_db);
  }

  /// Reschedules today's remaining Scheduled cigarettes from now on, keeping
  /// the Daily plan's target and every resolved cigarette.
  Future<void> regenerateToday() async {
    final now = _clock();
    final plan = await _db.dailyPlanDao.getPlanForDay(now);
    if (plan == null) {
      if (await _createTodayPlan(now)) await _notifications.sync(_db);
      return;
    }
    final cigarettes = await _db.plannedCigaretteDao.getForPlanId(plan.id);
    final scheduled = cigarettes.where(
      (c) => c.status == CigaretteStatus.scheduled,
    );
    // A Recovery allowance sits on a zero target, so what is left of it is
    // its Scheduled cigarettes, not the target minus the resolved ones.
    final remaining =
        isRecoveryAllowance(
          target: plan.targetCigarettes,
          planned: cigarettes.length,
        )
        ? scheduled.length
        : (plan.targetCigarettes - (cigarettes.length - scheduled.length))
              .clamp(0, 100);
    final schedule = await _schedule(
      now,
      targetCigarettes: remaining,
      startingFromNow: true,
    );
    await _db.transaction(() async {
      for (final cigarette in scheduled) {
        await _db.plannedCigaretteDao.deletePlannedCigarette(cigarette.id);
      }
      await _insertSlots(plan.id, schedule.slots);
    });
    await _notifications.sync(_db);
  }

  /// Saves the user's profile [details] with their Smoking window in one
  /// write, creating the profile when there is none (onboarding). See
  /// [changeSmokingWindow] for how the window is validated and applied.
  Future<void> saveProfile(
    UserProfileCompanion details, {
    required SmokingWindow window,
  }) => _saveProfile(details, window, createIfMissing: true);

  /// Saves the user's Smoking window on their existing profile; does
  /// nothing without one. Throws [InvalidSmokingWindow] without changing
  /// anything when the last time is not after the first. A changed window
  /// reschedules today's remaining Scheduled cigarettes inside it.
  Future<void> changeSmokingWindow(SmokingWindow window) => _saveProfile(
    const UserProfileCompanion(),
    window,
    createIfMissing: false,
  );

  /// Saves the user's Taper pace on their existing profile; does nothing
  /// without one. It applies from the next Daily plan on.
  Future<void> changeTaperPace(TaperPace pace) async {
    final profile = await _db.userProfileDao.getLastUserProfile();
    if (profile == null) return;
    await _db.userProfileDao.writeUserProfile(
      profile.id,
      UserProfileCompanion(taperPace: drift.Value(pace.name)),
    );
  }

  /// Saves the user's Goal on their existing profile; does nothing without
  /// one. Stored targets stay as they are: the Goal applies from the next
  /// Daily plan on, and never raises a target (docs/adr/0004).
  Future<void> changeGoal(Goal goal) async {
    final profile = await _db.userProfileDao.getLastUserProfile();
    if (profile == null) return;
    await _db.userProfileDao.writeUserProfile(
      profile.id,
      UserProfileCompanion(goalCigarettes: drift.Value(goal.cigarettesPerDay)),
    );
  }

  /// The one write path for the Smoking window.
  Future<void> _saveProfile(
    UserProfileCompanion details,
    SmokingWindow window, {
    required bool createIfMissing,
  }) async {
    if (!window.isValid) throw InvalidSmokingWindow(window);
    final profile = await _db.userProfileDao.getLastUserProfile();
    if (profile == null && !createIfMissing) return;
    final row = details.copyWith(
      firstCigaretteMinute: drift.Value(window.firstMinute),
      lastCigaretteMinute: drift.Value(window.lastMinute),
    );
    if (profile == null) {
      await _db.userProfileDao.insertUserProfile(row);
    } else {
      await _db.userProfileDao.writeUserProfile(profile.id, row);
    }
    if (profile?.smokingWindow != window &&
        await _db.dailyPlanDao.getPlanForDay(_clock()) != null) {
      await regenerateToday();
    }
  }

  /// Adds a Recovery allowance to today's empty zero-target Daily plan; the
  /// target stays zero. Never touches resolved cigarettes or other days.
  /// Returns how many Planned cigarettes were created (0 when not
  /// applicable).
  Future<int> addRecoveryAllowance() async {
    final now = _clock();
    final profile = await _db.userProfileDao.getLastUserProfile();
    final times = recoveryAllowanceTimes(
      now: now,
      baselineCigarettesPerDay: profile?.cigarettesPerDay ?? 1,
      window: profile?.smokingWindow ?? SmokingWindow.defaultWindow,
    );
    if (times.isEmpty) return 0;
    final history = await _history(now);

    final created = await _db.transaction(() async {
      final plan = await _db.dailyPlanDao.getPlanForDay(now);
      if (plan == null || plan.targetCigarettes != 0) return 0;
      if (await _hasRecoveryAllowance(plan)) return 0;
      for (final time in times) {
        await _db.plannedCigaretteDao.insertPlannedCigarette(
          PlannedCigaretteCompanion(
            planId: drift.Value(plan.id),
            plannedTime: drift.Value(time),
            status: const drift.Value(CigaretteStatus.scheduled),
            notes: drift.Value(_adviceAt(time, history)),
          ),
        );
      }
      return times.length;
    });
    if (created > 0) await _notifications.sync(_db);
    return created;
  }

  /// The target a Plan restart started now would give tomorrow's Daily
  /// plan (see [planRestartTarget] in plan_restart.dart).
  Future<int> planRestartPreview() async {
    final now = _clock();
    final profile = await _db.userProfileDao.getLastUserProfile();
    return planRestartTarget(
      smokedPerDay: [
        for (var back = 1; back <= planRestartDays; back++)
          await _db.smokingEventDao.countOnDay(
            DateTime(now.year, now.month, now.day - back),
          ),
      ],
      baseline: _baseline(profile),
      goal: Goal.fromCigarettes(profile?.goalCigarettes),
    );
  }

  /// Starts a Plan restart (docs/adr/0004): stores tomorrow's Daily plan
  /// now, at [planRestartPreview]'s target and marked as restarted, so the
  /// taper carries on from it as the latest stored target and its On-target
  /// run starts there, even at the previous target.
  /// Today's Daily plan and all history stay as they are. Restarting again
  /// before tomorrow replaces the stored plan. Returns the new target.
  Future<int> restartPlan() async {
    final now = _clock();
    final tomorrow = DateTime(now.year, now.month, now.day + 1);
    final target = await planRestartPreview();
    final schedule = await _schedule(tomorrow, targetCigarettes: target);
    await _db.transaction(() async {
      final stored = await _db.dailyPlanDao.getPlanForDay(tomorrow);
      if (stored != null) {
        for (final c in await _db.plannedCigaretteDao.getForPlanId(stored.id)) {
          await _db.plannedCigaretteDao.deletePlannedCigarette(c.id);
        }
        await _db.dailyPlanDao.deleteDailyPlan(stored.id);
      }
      await _insertPlan(tomorrow, schedule, restarted: true);
    });
    await _notifications.sync(_db);
    return target;
  }

  /// Returns whether this call created the plan; a concurrent caller that
  /// got there first wins and this one does nothing.
  Future<bool> _createTodayPlan(DateTime now) async {
    final schedule = await _schedule(
      now,
      targetCigarettes: await _taperedTarget(now),
    );
    return _db.transaction(() async {
      if (await _db.dailyPlanDao.getPlanForDay(now) != null) return false;
      await _insertPlan(now, schedule);
      return true;
    });
  }

  Future<void> _insertPlan(
    DateTime day,
    AdaptivePlanSchedule schedule, {
    bool restarted = false,
  }) async {
    final planId = await _db.dailyPlanDao.insertDailyPlan(
      DailyPlanCompanion(
        date: drift.Value(day),
        status: const drift.Value(Status.inProgress),
        targetCigarettes: drift.Value(schedule.targetCigarettes),
        restarted: drift.Value(restarted),
      ),
    );
    await _insertSlots(planId, schedule.slots);
  }

  /// Today's Daily plan target, tapered from earlier Daily plans at the
  /// user's Taper pace toward their Goal.
  Future<int> _taperedTarget(DateTime now) async {
    final profile = await _db.userProfileDao.getLastUserProfile();
    final fagerstrom = await _db.fagerstromResultDao.getLastFagerstromResult();
    final earlier = await _db.dailyPlanDao.getPlansBefore(now);
    return taperedTarget(
      baseline: _baseline(profile),
      fagerstromScore: fagerstrom?.score,
      pace: TaperPace.fromName(profile?.taperPace),
      goal: Goal.fromCigarettes(profile?.goalCigarettes),
      previousPlans: [
        // Only these plans can be part of the run; skip reading the rest.
        for (final plan in plansInCurrentRun(
          earlier,
          targetOf: (p) => p.targetCigarettes,
          restartedOf: (p) => p.restarted,
        ))
          PreviousDailyPlan(
            target: plan.targetCigarettes,
            smoked: await _db.smokingEventDao.countOnDay(plan.date),
            resolved: !(await _db.plannedCigaretteDao.getForPlanId(plan.id))
                .any((c) => c.status == CigaretteStatus.pendingConfirmation),
            restarted: plan.restarted,
          ),
      ],
    );
  }

  Future<void> _insertSlots(
    int planId,
    List<PlannedCigaretteSlot> slots,
  ) async {
    for (final slot in slots) {
      await _db.plannedCigaretteDao.insertPlannedCigarette(
        PlannedCigaretteCompanion(
          planId: drift.Value(planId),
          status: const drift.Value(CigaretteStatus.scheduled),
          plannedTime: drift.Value(slot.time),
          notes: drift.Value(slot.notes),
        ),
      );
    }
  }

  /// Gathers the scheduler's inputs from the user's profile and history.
  Future<AdaptivePlanSchedule> _schedule(
    DateTime now, {
    required int targetCigarettes,
    bool startingFromNow = false,
  }) async {
    final profile = await _db.userProfileDao.getLastUserProfile();
    final fagerstrom = await _db.fagerstromResultDao.getLastFagerstromResult();
    final history = await _history(now);
    final window = profile?.smokingWindow ?? SmokingWindow.defaultWindow;
    return const AdaptivePlanScheduler().createSchedule(
      date: now,
      baselineCigarettes: _baseline(profile),
      fagerstromScore: fagerstrom?.score ?? 10,
      window: startingFromNow ? window.remainingFrom(now) : window,
      cravings: history.cravings,
      smokingEvents: history.smokingEvents,
      mealTimes: history.mealTimes,
      targetCigarettes: targetCigarettes,
    );
  }

  /// The user's Cravings, Smoking events and enabled meal times on [day]'s
  /// date: what the scheduler places Planned cigarettes and Advice from.
  Future<_History> _history(DateTime day) async {
    final meals = await _db.mealScheduleDao.getAllMealSchedules();
    final cravings = await _db.cravingEventsDao.getAllCravingEvents();
    final smokingEvents = await _db.smokingEventDao.getAllSmokingEvents();
    return (
      cravings: [
        for (final c in cravings)
          CravingPattern(timestamp: c.timestamp, intensity: c.intensity),
      ],
      smokingEvents: [for (final e in smokingEvents) e.timestamp],
      mealTimes: [
        for (final meal in meals)
          if (meal.enabled) _mealDateTime(day, meal.time),
      ],
    );
  }

  /// The Advice for a Planned cigarette at [time].
  static String _adviceAt(DateTime time, _History history) =>
      const AdaptivePlanScheduler().adviceFor(
        time: time,
        cravings: history.cravings,
        smokingEvents: history.smokingEvents,
        mealTimes: history.mealTimes,
      );

  /// The Advice for a Planned cigarette moved to [time].
  Future<String> _adviceFor(DateTime time) async =>
      _adviceAt(time, await _history(time));

  /// Baseline from the profile; 20 before onboarding has saved one.
  static int _baseline(UserProfileData? profile) =>
      profile?.cigarettesPerDay ?? 20;

  /// Meal times are stored as hour.minute, e.g. 13.30.
  static DateTime _mealDateTime(DateTime day, double mealTime) {
    final hour = mealTime.floor();
    final minute = ((mealTime - hour) * 100).round();
    return DateTime(day.year, day.month, day.day, hour, minute);
  }

  Future<void> _resolveOne(int id, Resolution resolution, DateTime now) async {
    final cigarette = await _db.plannedCigaretteDao.getById(id);
    final status = cigarette?.status;
    if (cigarette == null || !_allows(status!, resolution)) {
      throw ResolutionRejected(id, status, resolution);
    }
    final reason = drift.Value(resolution.reason ?? cigarette.actionReason);

    switch (resolution) {
      case Smoked(:final at, :final trigger, :final notes):
        final smokedAt =
            at ??
            (status == CigaretteStatus.pendingConfirmation
                ? cigarette.plannedTime
                : now);
        await _db.plannedCigaretteDao.updatePlannedCigarette(
          cigarette.copyWith(
            status: CigaretteStatus.smoked,
            actualTime: drift.Value(smokedAt),
            actionReason: reason,
          ),
        );
        await _db.smokingEventDao.insertSmokingEvent(
          SmokingEventCompanion(
            timestamp: drift.Value(smokedAt),
            plannedCigaretteId: drift.Value(id),
            trigger: drift.Value(trigger?.key ?? ''),
            notes: drift.Value(notes),
          ),
        );
      case Skipped():
        await _db.plannedCigaretteDao.updatePlannedCigarette(
          cigarette.copyWith(
            status: CigaretteStatus.skipped,
            actionReason: reason,
          ),
        );
      case Delayed(:final minutes):
        final base = cigarette.plannedTime.isAfter(now)
            ? cigarette.plannedTime
            : now;
        final to = base.add(Duration(minutes: minutes));
        await _db.plannedCigaretteDao.updatePlannedCigarette(
          cigarette.copyWith(
            plannedTime: to,
            notes: drift.Value(await _adviceFor(to)),
            actionReason: reason,
          ),
        );
      case Rescheduled(:final to):
        await _db.plannedCigaretteDao.updatePlannedCigarette(
          cigarette.copyWith(
            plannedTime: to,
            notes: drift.Value(await _adviceFor(to)),
            actionReason: reason,
          ),
        );
    }
  }

  static bool _allows(CigaretteStatus status, Resolution resolution) =>
      switch (resolution) {
        Smoked() || Skipped() =>
          status == CigaretteStatus.scheduled ||
              status == CigaretteStatus.pendingConfirmation,
        Delayed() || Rescheduled() => status == CigaretteStatus.scheduled,
      };

  Future<bool> _hasRecoveryAllowance(DailyPlanData plan) async =>
      isRecoveryAllowance(
        target: plan.targetCigarettes,
        planned: (await _db.plannedCigaretteDao.getForPlanId(plan.id)).length,
      );

  static bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}

typedef _History = ({
  List<CravingPattern> cravings,
  List<DateTime> smokingEvents,
  List<DateTime> mealTimes,
});

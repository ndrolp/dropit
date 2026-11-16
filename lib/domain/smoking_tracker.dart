import 'package:drift/drift.dart' as drift;
import 'package:dropit/core/models/smoke_free_recovery.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';

/// Port for keeping scheduled-cigarette notifications in step with the plan.
/// Adapters: the flutter_local_notifications one in the app, a fake in tests.
abstract interface class PlanNotifications {
  Future<void> sync(AppDatabase database);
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
  const Smoked({this.at, this.trigger = '', this.notes = '', super.reason});

  final DateTime? at;
  final String trigger;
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

final class SmokeRecorded {
  const SmokeRecorded({required this.offerRecovery});

  /// True when an unplanned smoke broke today's zero-target Daily plan, so
  /// the user may want a short recovery plan (see [SmokingTracker.createRecoveryPlan]).
  final bool offerRecovery;
}

/// Every write to the smoking record goes through here: Resolutions of
/// Planned cigarettes, Smoking events, Cravings and recovery plans. Each
/// write runs in one transaction and resyncs notifications afterwards.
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
    String trigger = '',
    String notes = '',
  }) async {
    final todayPlan = await _db.dailyPlanDao.getTodayPlan();
    final offerRecovery =
        _sameDay(at, _clock()) && todayPlan?.targetCigarettes == 0;
    await _db.smokingEventDao.insertSmokingEvent(
      SmokingEventCompanion(
        timestamp: drift.Value(at),
        trigger: drift.Value(trigger),
        notes: drift.Value(notes),
      ),
    );
    await _notifications.sync(_db);
    return SmokeRecorded(offerRecovery: offerRecovery);
  }

  Future<void> recordCraving({
    required DateTime at,
    required int intensity,
    String trigger = '',
    bool resolved = false,
  }) => _db.cravingEventsDao.insertCravingEvent(
    CravingEventCompanion(
      timestamp: drift.Value(at),
      intensity: drift.Value(intensity),
      trigger: drift.Value(trigger),
      resolved: drift.Value(resolved),
    ),
  );

  /// Turns today's empty zero-target Daily plan into a short recovery plan.
  /// Never touches resolved cigarettes or other days. Returns how many
  /// Planned cigarettes were created (0 when not applicable).
  Future<int> createRecoveryPlan() async {
    final now = _clock();
    final profile = await _db.userProfileDao.getLastUserProfile();
    final slots = buildSmokeFreeRecoverySlots(
      now: now,
      baselineCigarettesPerDay: profile?.cigarettesPerDay ?? 1,
    );
    if (slots.isEmpty) return 0;

    final created = await _db.transaction(() async {
      final plan = await _db.dailyPlanDao.getTodayPlan();
      if (plan == null || plan.targetCigarettes != 0) return 0;
      final existing = await _db.plannedCigaretteDao.getForPlanId(plan.id);
      if (existing.isNotEmpty) return 0;
      await _db.dailyPlanDao.updateDailyPlan(
        plan.copyWith(targetCigarettes: slots.length),
      );
      for (final slot in slots) {
        await _db.plannedCigaretteDao.insertPlannedCigarette(
          PlannedCigaretteCompanion(
            planId: drift.Value(plan.id),
            plannedTime: drift.Value(slot.time),
            status: const drift.Value(CigaretteStatus.scheduled),
          ),
        );
      }
      return slots.length;
    });
    if (created > 0) await _notifications.sync(_db);
    return created;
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
            trigger: drift.Value(trigger),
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
        await _db.plannedCigaretteDao.updatePlannedCigarette(
          cigarette.copyWith(
            plannedTime: base.add(Duration(minutes: minutes)),
            actionReason: reason,
          ),
        );
      case Rescheduled(:final to):
        await _db.plannedCigaretteDao.updatePlannedCigarette(
          cigarette.copyWith(plannedTime: to, actionReason: reason),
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

  static bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}

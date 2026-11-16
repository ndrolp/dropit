import 'package:dropit/core/models/adaptive_plan_scheduler.dart';
import 'package:dropit/core/services/plan_notification_service.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/daily_plan.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';
import 'package:drift/drift.dart';

class PlanManager {
  PlanManager(this._db);

  final AppDatabase _db;
  final AdaptivePlanScheduler _scheduler = const AdaptivePlanScheduler();

  Future<void> createPlanCigarettes() async {
    final todaysPlan = await _db.dailyPlanDao.getTodayPlan();
    if (todaysPlan != null) {
      return;
    }

    final userData = await _db.userProfileDao.getLastUserProfile();
    final fagerstromResult = await _db.fagerstromResultDao
        .getLastFagerstromResult();
    final now = DateTime.now();
    final mealSchedules = await _db.mealScheduleDao.getAllMealSchedules();
    final cravings = await _db.cravingEventsDao.getAllCravingEvents();
    final smokingEvents = await _db.smokingEventDao.getAllSmokingEvents();
    final schedule = _scheduler.createSchedule(
      date: now,
      baselineCigarettes: userData?.cigarettesPerDay ?? 20,
      fagerstromScore: fagerstromResult?.score ?? 10,
      firstCigaretteMinutes: userData?.firstCigarreteMinutes ?? 0,
      cravings: cravings
          .map(
            (craving) => CravingPattern(
              timestamp: craving.timestamp,
              intensity: craving.intensity,
            ),
          )
          .toList(),
      smokingEvents: smokingEvents.map((event) => event.timestamp).toList(),
      mealTimes: mealSchedules
          .where((meal) => meal.enabled)
          .map((meal) => _mealDateTime(now, meal.time))
          .toList(),
    );
    final planId = await _db.dailyPlanDao.insertDailyPlan(
      DailyPlanCompanion(
        date: Value(now),
        status: const Value(Status.inProgress),
        targetCigarettes: Value(schedule.targetCigarettes),
      ),
    );

    for (final slot in schedule.slots) {
      await _db.plannedCigaretteDao.insertPlannedCigarette(
        PlannedCigaretteCompanion(
          planId: Value(planId),
          status: const Value(CigaretteStatus.scheduled),
          plannedTime: Value(slot.time),
          notes: Value(slot.notes),
        ),
      );
    }
    await PlanNotificationService.instance.sync(_db);
  }

  Future<void> regeneratePendingCigarettes() async {
    final plan = await _db.dailyPlanDao.getTodayPlan();
    if (plan == null) {
      await createPlanCigarettes();
      return;
    }

    final now = DateTime.now();
    final cigarettes = await _db.plannedCigaretteDao.getForPlanId(plan.id);
    final preserved = cigarettes
        .where((cigarette) => cigarette.status != CigaretteStatus.scheduled)
        .length;
    final remainingTarget = (plan.targetCigarettes - preserved).clamp(0, 100);
    final userData = await _db.userProfileDao.getLastUserProfile();
    final fagerstromResult = await _db.fagerstromResultDao
        .getLastFagerstromResult();
    final mealSchedules = await _db.mealScheduleDao.getAllMealSchedules();
    final cravings = await _db.cravingEventsDao.getAllCravingEvents();
    final smokingEvents = await _db.smokingEventDao.getAllSmokingEvents();
    final schedule = _scheduler.createSchedule(
      date: now,
      baselineCigarettes: userData?.cigarettesPerDay ?? 20,
      fagerstromScore: fagerstromResult?.score ?? 10,
      firstCigaretteMinutes: _nextSlotMinute(
        now,
        userData?.firstCigarreteMinutes ?? 0,
      ),
      cravings: cravings
          .map(
            (craving) => CravingPattern(
              timestamp: craving.timestamp,
              intensity: craving.intensity,
            ),
          )
          .toList(),
      smokingEvents: smokingEvents.map((event) => event.timestamp).toList(),
      mealTimes: mealSchedules
          .where((meal) => meal.enabled)
          .map((meal) => _mealDateTime(now, meal.time))
          .toList(),
      targetCigarettes: remainingTarget,
    );

    await _db.transaction(() async {
      for (final cigarette in cigarettes) {
        if (cigarette.status == CigaretteStatus.scheduled) {
          await _db.plannedCigaretteDao.deletePlannedCigarette(cigarette.id);
        }
      }
      for (final slot in schedule.slots) {
        await _db.plannedCigaretteDao.insertPlannedCigarette(
          PlannedCigaretteCompanion(
            planId: Value(plan.id),
            status: const Value(CigaretteStatus.scheduled),
            plannedTime: Value(slot.time),
            notes: Value(slot.notes),
          ),
        );
      }
    });
    await PlanNotificationService.instance.sync(_db);
  }

  int _nextSlotMinute(DateTime now, int firstCigaretteMinutes) {
    final currentMinute = now.hour * 60 + now.minute;
    final nextHalfHour = ((currentMinute + 29) ~/ 30) * 30;
    return nextHalfHour > firstCigaretteMinutes
        ? nextHalfHour
        : firstCigaretteMinutes;
  }

  DateTime _mealDateTime(DateTime date, double mealTime) {
    final hour = mealTime.floor();
    final minute = ((mealTime - hour) * 100).round();
    return DateTime(date.year, date.month, date.day, hour, minute);
  }
}

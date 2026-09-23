import 'package:dropit/database/database.dart';
import 'package:drift/drift.dart';
import 'package:dropit/database/tables/daily_plan.dart';
import 'package:dropit/database/tables/planed_cigarrete.dart';

class PlanManager {
  // Singleton instance
  static final PlanManager _instance = PlanManager._internal();
  late AppDatabase _db;

  // Private constructor
  PlanManager._internal();

  // Factory constructor to return the singleton instance
  factory PlanManager(AppDatabase db) {
    db = db;
    return _instance;
  }

  // Example method to demonstrate functionality
  void managePlan() {
    print("Managing plan...");
  }

  Future<void> createPlanCigarretes(AppDatabase db) async {
    DailyPlanData? todaysPlan = await db.dailyPlanDao.getTodayPlan();
    final UserProfileData? userData = await db.userProfileDao
        .getLastUserProfile();
    final FagerstromResultData? fagerstromResult = await db.fagerstromResultDao
        .getLastFagerstromResult();
    final int ammountOfPlans = await db.dailyPlanDao.getTotalPlans();

    final startingCigarretes = userData?.cigarettesPerDay ?? 20;
    final fagerstromScore = fagerstromResult?.score ?? 10;
    int cigarettesPlanned = 0;

    if (todaysPlan == null) {
      int fagerstromMultiplier = 1;

      switch (fagerstromScore) {
        case 0:
        case 1:
        case 2:
          fagerstromMultiplier = 3;
          break;
        case 3:
        case 4:
          fagerstromMultiplier = 2;
          break;
        case 5:
        case 6:
          break;
        case 7:
        case 8:
          fagerstromMultiplier = 1;
          break;
        case 9:
        case 10:
          fagerstromMultiplier = 1;
          break;
      }

      cigarettesPlanned =
          startingCigarretes - (ammountOfPlans * fagerstromMultiplier);

      print("Starting cigarettes: $startingCigarretes");

      await db.dailyPlanDao.insertDailyPlan(
        DailyPlanCompanion(
          date: Value(DateTime.now()),
          status: Value(Status.inProgress),
          targetCigarettes: Value(cigarettesPlanned),
        ),
      );
    }
    final List<MealScheduleData> meals = await db.mealScheduleDao
        .getAllMealSchedules();

    for (final meal in meals) {
      final hours = meal.time.floor();
      final minutes = ((meal.time - hours) * 100).round();
      final now = DateTime.now();

      await db.planedCigarreteDao.insertPlanedCigarrete(
        PlanedCigarreteCompanion(
          planId: Value(todaysPlan?.id ?? 0),
          status: Value(CigarreteStatus.planed),
          planedTime: Value(
            DateTime(now.year, now.month, now.day, hours, minutes),
          ),
        ),
      );

      todaysPlan = await db.dailyPlanDao.getTodayPlan();
    }

    final times = createTimesExcludingMeals(cigarettesPlanned, meals);
    for (final time in times) {
      await db.planedCigarreteDao.insertPlanedCigarrete(
        PlanedCigarreteCompanion(
          planId: Value(todaysPlan!.id),
          status: Value(CigarreteStatus.planed),
          planedTime: Value(time),
        ),
      );
    }
  }

  List<DateTime> createTimesExcludingMeals(
    int plannedCigarretes,
    List<MealScheduleData> meals,
  ) {
    final List<DateTime> times = [];
    final now = DateTime.now();
    final startTime = DateTime(now.year, now.month, now.day, 8, 0);
    final endTime = DateTime(now.year, now.month, now.day, 22, 0);
    final totalMinutes = endTime.difference(startTime).inMinutes;
    final interval = totalMinutes ~/ plannedCigarretes;
    print("Interval: $interval minutes");

    for (int i = 0; i < plannedCigarretes; i++) {
      final time = startTime.add(Duration(minutes: i * interval));
      if (!isDuringMeal(time, meals)) {
        times.add(time);
      }
    }

    return times;
  }

  bool isDuringMeal(DateTime time, List<MealScheduleData> meals) {
    for (final meal in meals) {
      final hours = meal.time.floor();
      final minutes = ((meal.time - hours) * 100).round();
      final mealTime = DateTime(
        time.year,
        time.month,
        time.day,
        hours,
        minutes,
      );
      if (time.isAtSameMomentAs(mealTime)) {
        return true;
      }
    }
    return false;
  }
}

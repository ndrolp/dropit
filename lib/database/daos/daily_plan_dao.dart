import 'package:drift/drift.dart';

import "../tables/daily_plan.dart";
import "../database.dart";

part "daily_plan_dao.g.dart";

@DriftAccessor(tables: [DailyPlan])
class DailyPlanDao extends DatabaseAccessor<AppDatabase>
    with _$DailyPlanDaoMixin {
  DailyPlanDao(AppDatabase db) : super(db);

  Future<List<DailyPlanData>> getAllDailyPlans() async {
    return await select(dailyPlan).get();
  }

  Future<void> insertDailyPlan(DailyPlanCompanion dailyPlanCompanion) async {
    await into(dailyPlan).insert(dailyPlanCompanion);
  }

  Future<void> updateDailyPlan(DailyPlanData dailyPlanData) async {
    await update(dailyPlan).replace(dailyPlanData);
  }

  Future<void> deleteDailyPlan(int id) async {
    await (delete(dailyPlan)..where((tbl) => tbl.id.equals(id))).go();
  }
}

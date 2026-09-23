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

  Future<void> deleteAllDailyPlans() async {
    await delete(dailyPlan).go();
  }

  Future<void> updateDailyPlan(DailyPlanData dailyPlanData) async {
    await update(dailyPlan).replace(dailyPlanData);
  }

  Future<void> deleteDailyPlan(int id) async {
    await (delete(dailyPlan)..where((tbl) => tbl.id.equals(id))).go();
  }

  Future<DailyPlanData?> getLastDailyPlan() async {
    return await (select(dailyPlan)
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.date)])
          ..limit(1))
        .getSingleOrNull();
  }

  Future<int> getTotalPlans() async {
    final countExp = dailyPlan.id.count();
    final query = selectOnly(dailyPlan)..addColumns([countExp]);
    final result = await query.getSingle();
    return result.read(countExp) ?? 0;
  }

  Future<DailyPlanData?> getTodayPlan() async {
    final today = DateTime.now();
    final todayStart = DateTime(today.year, today.month, today.day);
    final todayEnd = todayStart.add(const Duration(days: 1));

    return await (select(dailyPlan)..where(
          (tbl) =>
              tbl.date.isBiggerOrEqualValue(todayStart) &
              tbl.date.isSmallerThanValue(todayEnd),
        ))
        .getSingleOrNull();
  }
}

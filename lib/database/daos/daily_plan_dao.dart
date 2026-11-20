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

  Future<int> insertDailyPlan(DailyPlanCompanion dailyPlanCompanion) {
    return into(dailyPlan).insert(dailyPlanCompanion);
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

  /// The latest Daily plan on a calendar day before [day]'s, if any.
  Future<DailyPlanData?> getLatestPlanBefore(DateTime day) {
    final start = DateTime(day.year, day.month, day.day);
    return (select(dailyPlan)
          ..where((tbl) => tbl.date.isSmallerThanValue(start))
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.date)])
          ..limit(1))
        .getSingleOrNull();
  }

  /// Every Daily plan before the calendar day containing [day], most
  /// recent first.
  Future<List<DailyPlanData>> getPlansBefore(DateTime day) {
    final start = DateTime(day.year, day.month, day.day);
    return (select(dailyPlan)
          ..where((tbl) => tbl.date.isSmallerThanValue(start))
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.date)]))
        .get();
  }

  /// The Daily plan for the calendar day containing [day], if any.
  Future<DailyPlanData?> getPlanForDay(DateTime day) {
    final start = DateTime(day.year, day.month, day.day);
    final end = start.add(const Duration(days: 1));
    return (select(dailyPlan)..where(
          (tbl) =>
              tbl.date.isBiggerOrEqualValue(start) &
              tbl.date.isSmallerThanValue(end),
        ))
        .getSingleOrNull();
  }
}

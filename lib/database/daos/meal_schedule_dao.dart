import 'package:drift/drift.dart';

import '../database.dart';
import '../tables/meal_schedule.dart';

part "meal_schedule_dao.g.dart";

@DriftAccessor(tables: [MealSchedule])
class MealScheduleDao extends DatabaseAccessor<AppDatabase>
    with _$MealScheduleDaoMixin {
  MealScheduleDao(AppDatabase db) : super(db);

  Future<List<MealScheduleData>> getAllMealSchedules() async {
    return await select(mealSchedule).get();
  }

  Future<void> insertMealSchedule(
    MealScheduleCompanion mealScheduleCompanion,
  ) async {
    await into(mealSchedule).insert(mealScheduleCompanion);
  }

  Future<void> updateMealSchedule(MealScheduleData mealScheduleData) async {
    await update(mealSchedule).replace(mealScheduleData);
  }

  Future<void> deleteMealSchedule(int id) async {
    await (delete(mealSchedule)..where((tbl) => tbl.id.equals(id))).go();
  }
}

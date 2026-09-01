// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal_schedule_dao.dart';

// ignore_for_file: type=lint
mixin _$MealScheduleDaoMixin on DatabaseAccessor<AppDatabase> {
  $MealScheduleTable get mealSchedule => attachedDatabase.mealSchedule;
  MealScheduleDaoManager get managers => MealScheduleDaoManager(this);
}

class MealScheduleDaoManager {
  final _$MealScheduleDaoMixin _db;
  MealScheduleDaoManager(this._db);
  $$MealScheduleTableTableManager get mealSchedule =>
      $$MealScheduleTableTableManager(_db.attachedDatabase, _db.mealSchedule);
}

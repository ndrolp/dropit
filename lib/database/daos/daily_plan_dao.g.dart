// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_plan_dao.dart';

// ignore_for_file: type=lint
mixin _$DailyPlanDaoMixin on DatabaseAccessor<AppDatabase> {
  $DailyPlanTable get dailyPlan => attachedDatabase.dailyPlan;
  DailyPlanDaoManager get managers => DailyPlanDaoManager(this);
}

class DailyPlanDaoManager {
  final _$DailyPlanDaoMixin _db;
  DailyPlanDaoManager(this._db);
  $$DailyPlanTableTableManager get dailyPlan =>
      $$DailyPlanTableTableManager(_db.attachedDatabase, _db.dailyPlan);
}

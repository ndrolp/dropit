import 'package:drift/drift.dart';

class MealSchedule extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get type => text().withDefault(const Constant(''))();
  RealColumn get time => real().withDefault(const Constant(0.0))();
  BoolColumn get enabled => boolean().withDefault(const Constant(true))();
}

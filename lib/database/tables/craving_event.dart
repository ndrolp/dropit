import 'package:drift/drift.dart';

class CravingEvent extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get timestamp => dateTime().withDefault(currentDateAndTime)();
  IntColumn get intensity => integer().withDefault(const Constant(0))();
  TextColumn get trigger => text().withDefault(const Constant(''))();
  BoolColumn get resolved => boolean().withDefault(const Constant(false))();
}

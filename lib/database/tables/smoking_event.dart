import 'package:drift/drift.dart';

class SmokingEvent extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get timestampt => dateTime().withDefault(currentDateAndTime)();
  BoolColumn get planned => boolean().withDefault(const Constant(false))();
  TextColumn get trigger => text().withDefault(const Constant(''))();
  TextColumn get notes => text().withDefault(const Constant(''))();
}

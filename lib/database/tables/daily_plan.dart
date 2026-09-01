import 'package:drift/drift.dart';

enum Status { notStarted, inProgress, completed, failed }

class DailyPlan extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get date => dateTime().withDefault(currentDateAndTime)();
  IntColumn get targetCigarettes => integer().withDefault(const Constant(0))();
  TextColumn get status => textEnum<Status>()();
}

import 'package:drift/drift.dart';

enum Status { notStarted, inProgress, completed, failed }

class DailyPlan extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get date => dateTime().withDefault(currentDateAndTime)();
  IntColumn get targetCigarettes => integer().withDefault(const Constant(0))();
  TextColumn get status => textEnum<Status>()();

  /// Whether a Plan restart began on this Daily plan: the On-target run
  /// starts fresh here, even at the previous target (docs/adr/0004).
  BoolColumn get restarted => boolean().withDefault(const Constant(false))();
}

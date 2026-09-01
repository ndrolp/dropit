import 'package:drift/drift.dart';

class FagerstromResult extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get score => integer().withDefault(const Constant(0))();
  TextColumn get answers => text().withDefault(const Constant(''))();
  DateTimeColumn get completedAt =>
      dateTime().withDefault(currentDateAndTime)();
}

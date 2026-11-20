import 'package:drift/drift.dart';

class CravingEvent extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get timestamp => dateTime().withDefault(currentDateAndTime)();
  IntColumn get intensity => integer().withDefault(const Constant(0))();
  TextColumn get trigger => text().withDefault(const Constant(''))();

  /// Whether the Craving was Resisted; legacy SQL name `resolved`
  /// (docs/adr/0002).
  BoolColumn get resisted =>
      boolean().named('resolved').withDefault(const Constant(false))();
}

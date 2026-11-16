import 'package:drift/drift.dart';

/// The single history of real smoking, planned or unplanned (docs/adr/0001).
/// SQL names keep their legacy spelling; see docs/adr/0002.
class SmokingEvent extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get timestamp =>
      dateTime().named('timestampt').withDefault(currentDateAndTime)();

  /// The Planned cigarette this smoke resolved; null for an Unplanned smoke.
  IntColumn get plannedCigaretteId => integer().nullable()();
  TextColumn get trigger => text().withDefault(const Constant(''))();
  TextColumn get notes => text().withDefault(const Constant(''))();
}

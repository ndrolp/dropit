import 'package:drift/drift.dart';

/// Stored by name (Drift `textEnum`); renaming a value needs a migration.
enum CigaretteStatus { scheduled, pendingConfirmation, smoked, skipped }

/// SQL names keep their legacy spelling; see docs/adr/0002.
class PlannedCigarette extends Table {
  @override
  String get tableName => 'planed_cigarrete';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get planId => integer()();
  DateTimeColumn get plannedTime => dateTime().named('planed_time')();
  TextColumn get status => textEnum<CigaretteStatus>()();
  TextColumn get notes => text().nullable()();
  TextColumn get actionReason => text().nullable()();
  DateTimeColumn get actualTime => dateTime().nullable()();
}

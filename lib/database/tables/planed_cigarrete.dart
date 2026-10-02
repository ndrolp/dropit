import 'package:drift/drift.dart';

enum CigarreteStatus { planed, pendingConfirmation, smoked, missed }

class PlanedCigarrete extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get planId => integer()();
  DateTimeColumn get planedTime => dateTime()();
  TextColumn get status => textEnum<CigarreteStatus>()();
  TextColumn get notes => text().nullable()();
  TextColumn get actionReason => text().nullable()();
  DateTimeColumn get actualTime => dateTime().nullable()();
}

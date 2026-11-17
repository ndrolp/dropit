import 'package:drift/drift.dart';

class AppSettings extends Table {
  IntColumn get id => integer().autoIncrement()();
  BoolColumn get remindersEnabled =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get notificationsEnabled =>
      boolean().withDefault(const Constant(false))();
  IntColumn get reminderTimeMinutes =>
      integer().withDefault(const Constant(20 * 60))();
  TextColumn get localeCode => text().nullable()();
  TextColumn get themeMode => text().nullable()();

  /// Whether the user finished or skipped the first-run guided tour.
  BoolColumn get guidedTourSeen =>
      boolean().withDefault(const Constant(false))();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

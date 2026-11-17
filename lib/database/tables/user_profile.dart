import 'package:drift/drift.dart';

class UserProfile extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get cigarettesPerDay => integer().withDefault(const Constant(0))();
  RealColumn get pricePerPack => real().withDefault(const Constant(0.0))();
  TextColumn get currencyCode => text().withDefault(const Constant('EUR'))();
  IntColumn get cigarettesPerPack => integer().withDefault(const Constant(0))();

  /// Smoking window bounds, in minutes since midnight (docs/adr/0003).
  IntColumn get firstCigaretteMinute =>
      integer().withDefault(const Constant(8 * 60))();
  IntColumn get lastCigaretteMinute =>
      integer().withDefault(const Constant(22 * 60 + 30))();
  DateTimeColumn get targetDate => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

import 'package:drift/drift.dart';

import '../../core/models/daily_plan_taper.dart';
import '../../core/models/smoking_window.dart';

class UserProfile extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get cigarettesPerDay => integer().withDefault(const Constant(0))();
  RealColumn get pricePerPack => real().withDefault(const Constant(0.0))();
  TextColumn get currencyCode => text().withDefault(const Constant('EUR'))();
  IntColumn get cigarettesPerPack => integer().withDefault(const Constant(0))();

  /// Smoking window bounds, in minutes since midnight (docs/adr/0003).
  IntColumn get firstCigaretteMinute =>
      integer().withDefault(const Constant(SmokingWindow.defaultFirstMinute))();
  IntColumn get lastCigaretteMinute =>
      integer().withDefault(const Constant(SmokingWindow.defaultLastMinute))();

  /// The Taper pace's name (see TaperPace); unknown names read as
  /// TaperPace.byDefault.
  TextColumn get taperPace =>
      text().withDefault(Constant(TaperPace.byDefault.name))();

  /// The Goal's N: cigarettes per day to Reduce to, or 0 for Quit (see
  /// Goal).
  IntColumn get goalCigarettes => integer().withDefault(const Constant(0))();
  DateTimeColumn get targetDate => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

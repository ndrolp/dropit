import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';

import "tables/user_profile.dart";
import "tables/planed_cigarrete.dart";
import "tables/meal_schedule.dart";
import "tables/craving_event.dart";
import "tables/fagerstrom_result.dart";

part 'database.g.dart';

@DriftDatabase(
  tables: [
    CravingEvent,
    PlanedCigarrete,
    MealSchedule,
    FagerstromResult,
    UserProfile,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'my_database',
      native: const DriftNativeOptions(
        // By default, `driftDatabase` from `package:drift_flutter` stores the
        // database files in `getApplicationDocumentsDirectory()`.
        databaseDirectory: getApplicationSupportDirectory,
      ),
      // If you need web support, see https://drift.simonbinder.eu/platforms/web/
    );
  }
}

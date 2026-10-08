import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

import "daos/craving_events_dao.dart";
import "daos/app_settings_dao.dart";
import "daos/daily_plan_dao.dart";
import "daos/fagerstrom_result_dao.dart";
import "daos/meal_schedule_dao.dart";
import "daos/planed_cigarrete_dao.dart";
import "daos/smoking_event_dao.dart";
import "daos/user_profile_dao.dart";
import "tables/craving_event.dart";
import "tables/app_settings.dart";
import "tables/daily_plan.dart";
import "tables/fagerstrom_result.dart";
import "tables/meal_schedule.dart";
import "tables/planed_cigarrete.dart";
import "tables/smoking_event.dart";
import "tables/user_profile.dart";

part 'database.g.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  return AppDatabase();
});

@DriftDatabase(
  tables: [
    CravingEvent,
    AppSettings,
    DailyPlan,
    FagerstromResult,
    MealSchedule,
    PlanedCigarrete,
    SmokingEvent,
    UserProfile,
  ],
  daos: [
    CravingEventsDao,
    AppSettingsDao,
    FagerstromResultDao,
    UserProfileDao,
    SmokingEventDao,
    PlanedCigarreteDao,
    DailyPlanDao,
    MealScheduleDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 6;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) => migrator.createAll(),
    onUpgrade: (migrator, from, to) async {
      if (from < 2) {
        await migrator.createTable(appSettings);
      }
      if (from < 3) {
        await migrator.addColumn(appSettings, appSettings.localeCode);
      }
      if (from < 4) {
        await customStatement(
          'ALTER TABLE planed_cigarrete ADD COLUMN action_reason TEXT',
        );
      }
      if (from < 5) {
        await customStatement(
          'ALTER TABLE app_settings ADD COLUMN theme_mode TEXT',
        );
      }
      if (from < 6) {
        await customStatement(
          "ALTER TABLE user_profile ADD COLUMN currency_code TEXT NOT NULL DEFAULT 'EUR'",
        );
      }
    },
  );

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

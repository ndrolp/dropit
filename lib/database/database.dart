import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

import '../core/models/daily_plan_taper.dart';
import '../core/models/smoking_window.dart';
import '../domain/legacy_smoke_links.dart';
import '../domain/trigger.dart';

import "daos/craving_events_dao.dart";
import "daos/app_settings_dao.dart";
import "daos/daily_plan_dao.dart";
import "daos/fagerstrom_result_dao.dart";
import "daos/meal_schedule_dao.dart";
import "daos/planned_cigarette_dao.dart";
import "daos/smoking_event_dao.dart";
import "daos/user_profile_dao.dart";
import "tables/craving_event.dart";
import "tables/app_settings.dart";
import "tables/daily_plan.dart";
import "tables/fagerstrom_result.dart";
import "tables/meal_schedule.dart";
import "tables/planned_cigarette.dart";
import "tables/smoking_event.dart";
import "tables/user_profile.dart";

part 'database.g.dart';

extension SmokingEventKind on SmokingEventData {
  /// Derived from the link to a Planned cigarette (docs/adr/0001).
  bool get planned => plannedCigaretteId != null;
}

extension ProfileSmokingWindow on UserProfileData {
  SmokingWindow get smokingWindow => SmokingWindow(
    firstMinute: firstCigaretteMinute,
    lastMinute: lastCigaretteMinute,
  );
}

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
    PlannedCigarette,
    SmokingEvent,
    UserProfile,
  ],
  daos: [
    CravingEventsDao,
    AppSettingsDao,
    FagerstromResultDao,
    UserProfileDao,
    SmokingEventDao,
    PlannedCigaretteDao,
    DailyPlanDao,
    MealScheduleDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 14;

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
      if (from < 7) {
        await _linkSmokingEventsToPlannedCigarettes();
        await customStatement(
          "UPDATE planed_cigarrete SET status = 'scheduled' WHERE status = 'planed'",
        );
        await customStatement(
          "UPDATE planed_cigarrete SET status = 'skipped' WHERE status = 'missed'",
        );
        // Rebuilds smoking_event from the current definition, dropping the
        // legacy `planned` flag now derived from planned_cigarette_id.
        await migrator.alterTable(TableMigration(smokingEvent));
      }
      if (from < 8) {
        await _storeTriggerKeys();
      }
      if (from < 9) {
        // Smoking window replaces minutes-until-first-cigarette; the old
        // value was never a time of day, so profiles get the defaults.
        await migrator.addColumn(userProfile, userProfile.firstCigaretteMinute);
        await migrator.addColumn(userProfile, userProfile.lastCigaretteMinute);
        // The rebuild below copies every current column, so v11's Taper
        // pace and v12's Goal have to exist by then too.
        await migrator.addColumn(userProfile, userProfile.taperPace);
        await migrator.addColumn(userProfile, userProfile.goalCigarettes);
        await migrator.alterTable(TableMigration(userProfile));
        await _resetRecoveryAllowanceTargets();
      }
      if (from < 10) {
        // Existing users see the guided tour once too. Upgrades from v1
        // created app_settings above with this column already.
        await _addColumnIfMissing(
          migrator,
          appSettings,
          appSettings.guidedTourSeen,
        );
      }
      if (from < 11) {
        // Taper pace (docs/adr/0004), defaulting to normal. Upgrades from
        // before v9 added it with the user_profile rebuild above.
        await _addColumnIfMissing(migrator, userProfile, userProfile.taperPace);
      }
      if (from < 12) {
        // The Goal, defaulting to Quit. Upgrades from before v9 added it
        // with the user_profile rebuild above.
        await _addColumnIfMissing(
          migrator,
          userProfile,
          userProfile.goalCigarettes,
        );
      }
      if (from < 13) {
        // Where a Plan restart began; earlier Daily plans began none.
        await _addColumnIfMissing(migrator, dailyPlan, dailyPlan.restarted);
      }
      if (from < 14) {
        // The old target date gave way to the Goal. Upgrades from before v9
        // already lost it in the user_profile rebuild above.
        if (await _hasColumn(userProfile, 'target_date')) {
          await migrator.alterTable(TableMigration(userProfile));
        }
      }
    },
  );

  /// Adds [column] to [table] unless an earlier step (a rebuild or table
  /// creation from the current definition) already did. Does nothing when
  /// the table does not exist.
  Future<void> _addColumnIfMissing(
    Migrator migrator,
    TableInfo table,
    GeneratedColumn column,
  ) async {
    final names = await _columnNames(table);
    if (names.isNotEmpty && !names.contains(column.name)) {
      await migrator.addColumn(table, column);
    }
  }

  Future<bool> _hasColumn(TableInfo table, String column) async =>
      (await _columnNames(table)).contains(column);

  Future<Set<String>> _columnNames(TableInfo table) async {
    final columns = await customSelect(
      'SELECT name FROM pragma_table_info(?)',
      variables: [Variable.withString(table.actualTableName)],
    ).get();
    return {for (final c in columns) c.read<String>('name')};
  }

  /// Schema v9: the old recovery plan raised a zero-target Daily plan's
  /// target to its 1-3 recovery cigarettes; a Recovery allowance now leaves
  /// it at zero, and the taper reads the previous stored target. Such a
  /// plan is told apart by all of:
  /// - its target is 1-3 (the old recovery plan's size),
  /// - an Unplanned smoke falls on its day no later than its first Planned
  ///   cigarette (the lapse that offered the recovery plan), and
  /// - its target rose: the previous Daily plan (after earlier resets) had
  ///   a lower target, or there is none.
  /// A recovery plan on a day after a non-zero target at least as high is
  /// missed; old targets moved by one at most, so that needs a Baseline of
  /// about one cigarette a day.
  Future<void> _resetRecoveryAllowanceTargets() async {
    DateTime date(Object? seconds) =>
        DateTime.fromMillisecondsSinceEpoch((seconds as int) * 1000);
    DateTime dayOf(DateTime t) => DateTime(t.year, t.month, t.day);
    final unplannedSmokeDays = <DateTime, DateTime>{};
    for (final row in await customSelect(
      'SELECT timestampt FROM smoking_event '
      'WHERE planned_cigarette_id IS NULL ORDER BY timestampt',
    ).get()) {
      final at = date(row.data['timestampt']);
      unplannedSmokeDays.putIfAbsent(dayOf(at), () => at);
    }
    int? previousTarget;
    for (final plan in await customSelect(
      'SELECT p.id, p.date, p.target_cigarettes, MIN(c.planed_time) AS first '
      'FROM daily_plan p LEFT JOIN planed_cigarrete c ON c.plan_id = p.id '
      'GROUP BY p.id ORDER BY p.date',
    ).get()) {
      final target = plan.data['target_cigarettes'] as int;
      final firstSmoke = unplannedSmokeDays[dayOf(date(plan.data['date']))];
      final firstCigarette = plan.data['first'];
      final lapsed =
          firstSmoke != null &&
          (firstCigarette == null || !firstSmoke.isAfter(date(firstCigarette)));
      final rose = previousTarget == null || target > previousTarget;
      if (target >= 1 && target <= 3 && lapsed && rose) {
        await customStatement(
          'UPDATE daily_plan SET target_cigarettes = 0 WHERE id = ?',
          [plan.data['id']],
        );
        previousTarget = 0;
      } else {
        previousTarget = target;
      }
    }
  }

  /// Schema v7: links legacy planned Smoking events and backfills missing
  /// ones. Uses raw SQL because the generated classes describe v7, not v6.
  Future<void> _linkSmokingEventsToPlannedCigarettes() async {
    await customStatement(
      'ALTER TABLE smoking_event ADD COLUMN planned_cigarette_id INTEGER NULL',
    );
    DateTime? date(Object? seconds) => seconds == null
        ? null
        : DateTime.fromMillisecondsSinceEpoch((seconds as int) * 1000);
    final cigarettes = await customSelect(
      "SELECT id, planed_time, actual_time FROM planed_cigarrete "
      "WHERE status = 'smoked'",
    ).get();
    final events = await customSelect(
      'SELECT id, timestampt FROM smoking_event WHERE planned = 1',
    ).get();
    final result = linkLegacyPlannedSmokes(
      smokedCigarettes: [
        for (final row in cigarettes)
          LegacySmokedCigarette(
            id: row.data['id'] as int,
            plannedTime: date(row.data['planed_time'])!,
            actualTime: date(row.data['actual_time']),
          ),
      ],
      plannedEvents: [
        for (final row in events)
          LegacyPlannedEvent(
            id: row.data['id'] as int,
            timestamp: date(row.data['timestampt'])!,
          ),
      ],
    );
    for (final MapEntry(key: eventId, value: cigaretteId)
        in result.links.entries) {
      await customStatement(
        'UPDATE smoking_event SET planned_cigarette_id = ? WHERE id = ?',
        [cigaretteId, eventId],
      );
    }
    for (final missing in result.backfill) {
      await customStatement(
        'INSERT INTO smoking_event '
        "(timestampt, planned, trigger, notes, planned_cigarette_id) "
        "VALUES (?, 1, '', '', ?)",
        [missing.at.millisecondsSinceEpoch ~/ 1000, missing.cigaretteId],
      );
    }
  }

  /// Schema v8: stored triggers become stable keys (lib/domain/trigger.dart).
  /// An unrecognized Smoking event trigger is kept in its notes.
  Future<void> _storeTriggerKeys() async {
    for (final row in await customSelect(
      'SELECT id, trigger, notes FROM smoking_event',
    ).get()) {
      final stored = row.data['trigger'] as String;
      final upgrade = upgradeLegacyTrigger(stored);
      if (upgrade.key == stored) continue;
      await customStatement(
        'UPDATE smoking_event SET trigger = ?, notes = ? WHERE id = ?',
        [
          upgrade.key,
          notesWithLegacyTrigger(
            row.data['notes'] as String,
            upgrade.unrecognized,
          ),
          row.data['id'],
        ],
      );
    }
    for (final row in await customSelect(
      'SELECT id, trigger FROM craving_event',
    ).get()) {
      final stored = row.data['trigger'] as String;
      final key = upgradeLegacyTrigger(stored).key;
      if (key == stored) continue;
      await customStatement(
        'UPDATE craving_event SET trigger = ? WHERE id = ?',
        [key, row.data['id']],
      );
    }
  }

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

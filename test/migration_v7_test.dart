import 'package:drift/native.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';
import 'package:flutter_test/flutter_test.dart';

import 'migration_v9_test.dart' show v8DailyPlan, v8UserProfile;

/// The tables the upgrade from v6 touches (v7 links smoking events, v8
/// rewrites triggers, v9 rebuilds user_profile and resets Daily plan
/// targets), exactly as v6 created them.
const _v6Schema = [
  'CREATE TABLE "craving_event" ("id" INTEGER NOT NULL PRIMARY KEY '
      'AUTOINCREMENT, "timestamp" INTEGER NOT NULL DEFAULT (CAST(strftime('
      "'%s', CURRENT_TIMESTAMP) AS INTEGER)), \"intensity\" INTEGER NOT NULL "
      "DEFAULT 0, \"trigger\" TEXT NOT NULL DEFAULT '', \"resolved\" INTEGER "
      'NOT NULL DEFAULT 0 CHECK ("resolved" IN (0, 1)))',
  'CREATE TABLE "planed_cigarrete" ("id" INTEGER NOT NULL PRIMARY KEY '
      'AUTOINCREMENT, "plan_id" INTEGER NOT NULL, "planed_time" INTEGER NOT '
      'NULL, "status" TEXT NOT NULL, "notes" TEXT NULL, "action_reason" TEXT '
      'NULL, "actual_time" INTEGER NULL)',
  'CREATE TABLE "smoking_event" ("id" INTEGER NOT NULL PRIMARY KEY '
      'AUTOINCREMENT, "timestampt" INTEGER NOT NULL DEFAULT (CAST(strftime('
      "'%s', CURRENT_TIMESTAMP) AS INTEGER)), \"planned\" INTEGER NOT NULL "
      'DEFAULT 0 CHECK ("planned" IN (0, 1)), "trigger" TEXT NOT NULL DEFAULT '
      "'', \"notes\" TEXT NOT NULL DEFAULT '')",
  v8DailyPlan, // Unchanged from v1 to v8.
  v8UserProfile, // Unchanged from v6 to v8; the v9 step rebuilds it.
];

void main() {
  final day = DateTime(2026, 10, 1);
  DateTime at(int hour, [int minute = 0]) =>
      day.copyWith(hour: hour, minute: minute);
  int s(DateTime t) => t.millisecondsSinceEpoch ~/ 1000;

  late AppDatabase db;

  setUp(() async {
    db = AppDatabase(
      NativeDatabase.memory(
        setup: (raw) {
          // Upgrading from v6 runs only the v7 and v8 steps, which touch
          // only these tables.
          for (final ddl in _v6Schema) {
            raw.execute(ddl);
          }
          raw.execute(
            'INSERT INTO planed_cigarrete (id, plan_id, planed_time, status, '
            'actual_time) VALUES '
            "(1, 1, ${s(at(9))}, 'smoked', ${s(at(9, 5))}), "
            "(2, 1, ${s(at(11))}, 'smoked', NULL), "
            "(3, 1, ${s(at(13))}, 'planed', NULL), "
            "(4, 1, ${s(at(15))}, 'missed', NULL), "
            "(5, 1, ${s(at(17))}, 'smoked', ${s(at(17))})",
          );
          raw.execute(
            'INSERT INTO smoking_event (id, timestampt, planned, trigger) '
            'VALUES '
            "(10, ${s(at(9, 5))}, 1, 'stress'), "
            "(11, ${s(at(10))}, 0, 'coffee'), "
            "(12, ${s(at(17, 2))}, 1, '')",
          );
          raw.execute('PRAGMA user_version = 6');
        },
      ),
    );
  });
  tearDown(() => db.close());

  Future<Map<int, SmokingEventData>> eventsById() async => {
    for (final e in await db.smokingEventDao.getAllSmokingEvents()) e.id: e,
  };

  test(
    'links a planned event to the cigarette smoked at the same time',
    () async {
      final events = await eventsById();
      expect(events[10]!.plannedCigaretteId, 1);
      expect(events[10]!.trigger, 'stress');
    },
  );

  test(
    'links a planned event to the nearest smoked cigarette that day',
    () async {
      expect((await eventsById())[12]!.plannedCigaretteId, 5);
    },
  );

  test('keeps unplanned events unlinked', () async {
    final unplanned = (await eventsById())[11]!;
    expect(unplanned.plannedCigaretteId, isNull);
    expect(unplanned.planned, isFalse);
  });

  test('backfills a Smoking event for a smoked cigarette that had none, '
      'timed at its planned time when no actual time was kept', () async {
    final backfilled = (await eventsById()).values
        .where((e) => e.plannedCigaretteId == 2)
        .single;
    expect(backfilled.timestamp, at(11));
    expect(await db.smokingEventDao.getAllSmokingEvents(), hasLength(4));
  });

  test('renames stored statuses to scheduled and skipped', () async {
    final statuses = {
      for (final c in await db.plannedCigaretteDao.getAllPlannedCigarettes())
        c.id: c.status,
    };
    expect(statuses[3], CigaretteStatus.scheduled);
    expect(statuses[4], CigaretteStatus.skipped);
  });

  test('drops the legacy planned column', () async {
    final columns = await db
        .customSelect('PRAGMA table_info(smoking_event)')
        .map((row) => row.read<String>('name'))
        .get();
    expect(columns, isNot(contains('planned')));
    expect(columns, contains('planned_cigarette_id'));
  });
}

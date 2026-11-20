import 'package:drift/native.dart';
import 'package:dropit/core/models/smoking_window.dart';
import 'package:dropit/database/database.dart';
import 'package:flutter_test/flutter_test.dart';

/// user_profile exactly as v8 created it; the v9 step rebuilds it.
const v8UserProfile =
    'CREATE TABLE "user_profile" ("id" INTEGER NOT NULL PRIMARY KEY '
    'AUTOINCREMENT, "cigarettes_per_day" INTEGER NOT NULL DEFAULT 0, '
    '"price_per_pack" REAL NOT NULL DEFAULT 0.0, "currency_code" TEXT NOT '
    "NULL DEFAULT 'EUR', \"cigarettes_per_pack\" INTEGER NOT NULL DEFAULT 0, "
    '"first_cigarrete_minutes" INTEGER NOT NULL DEFAULT 0, "target_date" '
    'INTEGER NULL, "created_at" INTEGER NOT NULL DEFAULT (CAST(strftime('
    "'%s', CURRENT_TIMESTAMP) AS INTEGER)))";

/// daily_plan exactly as v1 to v8 created it; the v9 step resets targets
/// the old recovery plan overwrote.
const v8DailyPlan =
    'CREATE TABLE "daily_plan" ("id" INTEGER NOT NULL PRIMARY KEY '
    'AUTOINCREMENT, "date" INTEGER NOT NULL DEFAULT (CAST(strftime('
    "'%s', CURRENT_TIMESTAMP) AS INTEGER)), \"target_cigarettes\" INTEGER "
    'NOT NULL DEFAULT 0, "status" TEXT NOT NULL)';

const _v8PlannedCigarette =
    'CREATE TABLE "planed_cigarrete" ("id" INTEGER NOT NULL PRIMARY KEY '
    'AUTOINCREMENT, "plan_id" INTEGER NOT NULL, "planed_time" INTEGER NOT '
    'NULL, "status" TEXT NOT NULL, "notes" TEXT NULL, "action_reason" TEXT '
    'NULL, "actual_time" INTEGER NULL)';

const _v8SmokingEvent =
    'CREATE TABLE "smoking_event" ("id" INTEGER NOT NULL PRIMARY KEY '
    'AUTOINCREMENT, "timestampt" INTEGER NOT NULL DEFAULT (CAST(strftime('
    "'%s', CURRENT_TIMESTAMP) AS INTEGER)), \"planned_cigarette_id\" "
    "INTEGER NULL, \"trigger\" TEXT NOT NULL DEFAULT '', \"notes\" TEXT NOT "
    "NULL DEFAULT '')";

void main() {
  DateTime on(int day, int hour) => DateTime(2026, 10, day, hour);
  int s(DateTime t) => t.millisecondsSinceEpoch ~/ 1000;

  late AppDatabase db;

  setUp(() {
    db = AppDatabase(
      NativeDatabase.memory(
        setup: (raw) {
          raw.execute(v8UserProfile);
          raw.execute(v8DailyPlan);
          raw.execute(_v8PlannedCigarette);
          raw.execute(_v8SmokingEvent);
          raw.execute(
            'INSERT INTO user_profile (id, cigarettes_per_day, '
            'first_cigarrete_minutes) VALUES (1, 15, 20)',
          );
          // 1: zero target. 2: lapse at 09:00, then the old recovery plan
          // raised the target to its 2 cigarettes. 3: a target of 1 with no
          // lapse. 4: a lapse on a target held at 1.
          raw.execute(
            'INSERT INTO daily_plan (id, date, target_cigarettes, status) '
            'VALUES '
            "(1, ${s(on(1, 7))}, 0, 'completed'), "
            "(2, ${s(on(2, 7))}, 2, 'completed'), "
            "(3, ${s(on(3, 7))}, 1, 'completed'), "
            "(4, ${s(on(4, 7))}, 1, 'completed')",
          );
          raw.execute(
            'INSERT INTO planed_cigarrete (plan_id, planed_time, status) '
            'VALUES '
            "(2, ${s(on(2, 12))}, 'skipped'), "
            "(2, ${s(on(2, 16))}, 'skipped'), "
            "(3, ${s(on(3, 12))}, 'skipped'), "
            "(4, ${s(on(4, 12))}, 'skipped')",
          );
          raw.execute(
            'INSERT INTO smoking_event (timestampt) VALUES '
            '(${s(on(2, 9))}), (${s(on(4, 9))})',
          );
          raw.execute('PRAGMA user_version = 8');
        },
      ),
    );
  });
  tearDown(() => db.close());

  test(
    'existing profiles get the default 08:00 to 22:30 Smoking window',
    () async {
      final profile = (await db.userProfileDao.getLastUserProfile())!;

      expect(profile.cigarettesPerDay, 15);
      expect(
        profile.smokingWindow,
        const SmokingWindow(firstMinute: 8 * 60, lastMinute: 22 * 60 + 30),
      );
    },
  );

  test('upgrading from before v9 gives profiles the Quit Goal and the '
      'normal Taper pace', () async {
    final profile = (await db.userProfileDao.getLastUserProfile())!;

    expect(profile.goalCigarettes, 0);
    expect(profile.taperPace, 'normal');
  });

  test('drops the minutes-until-first-cigarette column', () async {
    final columns = await db
        .customSelect('PRAGMA table_info(user_profile)')
        .get();

    expect(
      columns.map((c) => c.data['name']),
      isNot(contains('first_cigarrete_minutes')),
    );
  });

  group('Daily plan targets the old recovery plan overwrote', () {
    Future<int> target(int planId) async =>
        (await db.dailyPlanDao.getAllDailyPlans())
            .singleWhere((plan) => plan.id == planId)
            .targetCigarettes;

    test(
      'are reset to zero after a lapse on a zero-target Daily plan',
      () async {
        expect(await target(2), 0);
      },
    );

    test('are kept when there was no lapse that day', () async {
      expect(await target(3), 1);
    });

    test(
      'are kept when the target did not rise from the previous one',
      () async {
        expect(await target(4), 1);
      },
    );
  });
}

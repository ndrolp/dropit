import 'package:drift/native.dart';
import 'package:dropit/database/database.dart';
import 'package:flutter_test/flutter_test.dart';

/// daily_plan as v12 created it, before Plan restarts were marked.
const _v12DailyPlan =
    'CREATE TABLE "daily_plan" ("id" INTEGER NOT NULL PRIMARY KEY '
    'AUTOINCREMENT, "date" INTEGER NOT NULL DEFAULT '
    "(CAST(strftime('%s', CURRENT_TIMESTAMP) AS INTEGER)), "
    '"target_cigarettes" INTEGER NOT NULL DEFAULT 0, "status" TEXT NOT NULL)';

void main() {
  test('v13 marks no existing Daily plan as a Plan restart, keeping its '
      'details', () async {
    final db = AppDatabase(
      NativeDatabase.memory(
        setup: (raw) {
          raw.execute(_v12DailyPlan);
          raw.execute(
            'INSERT INTO daily_plan (id, date, target_cigarettes, status) '
            "VALUES (1, 1790000000, 4, 'inProgress')",
          );
          raw.execute('PRAGMA user_version = 12');
        },
      ),
    );
    addTearDown(db.close);

    final plan = (await db.dailyPlanDao.getAllDailyPlans()).single;

    expect(plan.targetCigarettes, 4);
    expect(plan.restarted, isFalse);
  });

  test(
    'v13 leaves a daily_plan that already has the column as it is',
    () async {
      final db = AppDatabase(
        NativeDatabase.memory(
          setup: (raw) {
            raw.execute(_v12DailyPlan);
            raw.execute(
              'ALTER TABLE daily_plan ADD COLUMN "restarted" INTEGER NOT NULL '
              'DEFAULT 0 CHECK ("restarted" IN (0, 1))',
            );
            raw.execute('PRAGMA user_version = 12');
          },
        ),
      );
      addTearDown(db.close);

      expect(await db.dailyPlanDao.getAllDailyPlans(), isEmpty);
    },
  );
}

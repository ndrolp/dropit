import 'package:drift/native.dart';
import 'package:dropit/database/database.dart';
import 'package:flutter_test/flutter_test.dart';

/// user_profile as v13 created it, still carrying the old target date.
const _v13UserProfile =
    'CREATE TABLE "user_profile" ("id" INTEGER NOT NULL PRIMARY KEY '
    'AUTOINCREMENT, "cigarettes_per_day" INTEGER NOT NULL DEFAULT 0, '
    '"price_per_pack" REAL NOT NULL DEFAULT 0.0, "currency_code" TEXT NOT '
    "NULL DEFAULT 'EUR', \"cigarettes_per_pack\" INTEGER NOT NULL DEFAULT 0, "
    '"first_cigarette_minute" INTEGER NOT NULL DEFAULT 480, '
    '"last_cigarette_minute" INTEGER NOT NULL DEFAULT 1380, "taper_pace" '
    "TEXT NOT NULL DEFAULT 'normal', \"goal_cigarettes\" INTEGER NOT NULL "
    'DEFAULT 0, "target_date" INTEGER NULL, "created_at" INTEGER NOT NULL '
    "DEFAULT (CAST(strftime('%s', CURRENT_TIMESTAMP) AS INTEGER)))";

void main() {
  test('v14 drops the old target date, keeping the profile', () async {
    final db = AppDatabase(
      NativeDatabase.memory(
        setup: (raw) {
          raw.execute(_v13UserProfile);
          raw.execute(
            'INSERT INTO user_profile (id, cigarettes_per_day, taper_pace, '
            "goal_cigarettes, target_date) VALUES (1, 20, 'fast', 5, "
            '1790000000)',
          );
          raw.execute('PRAGMA user_version = 13');
        },
      ),
    );
    addTearDown(db.close);

    final profile = await db.userProfileDao.getLastUserProfile();
    final columns = await db
        .customSelect("SELECT name FROM pragma_table_info('user_profile')")
        .get();

    expect(profile?.cigarettesPerDay, 20);
    expect(profile?.taperPace, 'fast');
    expect(profile?.goalCigarettes, 5);
    expect(
      columns.map((c) => c.read<String>('name')),
      isNot(contains('target_date')),
    );
  });
}

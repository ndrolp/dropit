import 'package:drift/native.dart';
import 'package:dropit/core/models/daily_plan_taper.dart';
import 'package:dropit/database/database.dart';
import 'package:flutter_test/flutter_test.dart';

/// user_profile as v11 created it, before the Goal.
const _v11UserProfile =
    'CREATE TABLE "user_profile" ("id" INTEGER NOT NULL PRIMARY KEY '
    'AUTOINCREMENT, "cigarettes_per_day" INTEGER NOT NULL DEFAULT 0, '
    '"price_per_pack" REAL NOT NULL DEFAULT 0.0, "currency_code" TEXT NOT '
    "NULL DEFAULT 'EUR', \"cigarettes_per_pack\" INTEGER NOT NULL DEFAULT 0, "
    '"first_cigarette_minute" INTEGER NOT NULL DEFAULT 480, '
    '"last_cigarette_minute" INTEGER NOT NULL DEFAULT 1380, "taper_pace" '
    "TEXT NOT NULL DEFAULT 'normal', \"target_date\" INTEGER NULL, "
    '"created_at" INTEGER NOT NULL DEFAULT '
    "(CAST(strftime('%s', CURRENT_TIMESTAMP) AS INTEGER)))";

void main() {
  test('v12 gives existing profiles the Quit Goal, keeping their '
      'details', () async {
    final db = AppDatabase(
      NativeDatabase.memory(
        setup: (raw) {
          raw.execute(_v11UserProfile);
          raw.execute(
            'INSERT INTO user_profile (id, cigarettes_per_day, taper_pace) '
            "VALUES (1, 20, 'fast')",
          );
          raw.execute('PRAGMA user_version = 11');
        },
      ),
    );
    addTearDown(db.close);

    final profile = await db.userProfileDao.getLastUserProfile();

    expect(profile?.cigarettesPerDay, 20);
    expect(profile?.taperPace, 'fast');
    expect(profile?.goalCigarettes, 0);
    expect(Goal.fromCigarettes(profile?.goalCigarettes), const Goal.quit());
  });
}

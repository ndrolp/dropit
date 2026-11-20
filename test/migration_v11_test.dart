import 'package:drift/native.dart';
import 'package:dropit/core/models/daily_plan_taper.dart';
import 'package:dropit/database/database.dart';
import 'package:flutter_test/flutter_test.dart';

/// user_profile as v9 and v10 created it, before the Taper pace.
const _v10UserProfile =
    'CREATE TABLE "user_profile" ("id" INTEGER NOT NULL PRIMARY KEY '
    'AUTOINCREMENT, "cigarettes_per_day" INTEGER NOT NULL DEFAULT 0, '
    '"price_per_pack" REAL NOT NULL DEFAULT 0.0, "currency_code" TEXT NOT '
    "NULL DEFAULT 'EUR', \"cigarettes_per_pack\" INTEGER NOT NULL DEFAULT 0, "
    '"first_cigarette_minute" INTEGER NOT NULL DEFAULT 480, '
    '"last_cigarette_minute" INTEGER NOT NULL DEFAULT 1380, "target_date" '
    'INTEGER NULL, "created_at" INTEGER NOT NULL DEFAULT '
    "(CAST(strftime('%s', CURRENT_TIMESTAMP) AS INTEGER)))";

void main() {
  test('v11 gives existing profiles the normal Taper pace, keeping their '
      'details', () async {
    final db = AppDatabase(
      NativeDatabase.memory(
        setup: (raw) {
          raw.execute(_v10UserProfile);
          raw.execute(
            'INSERT INTO user_profile (id, cigarettes_per_day) VALUES (1, 20)',
          );
          raw.execute('PRAGMA user_version = 10');
        },
      ),
    );
    addTearDown(db.close);

    final profile = await db.userProfileDao.getLastUserProfile();

    expect(profile?.cigarettesPerDay, 20);
    expect(TaperPace.fromName(profile?.taperPace), TaperPace.normal);
    expect(profile?.taperPace, 'normal');
  });
}

import 'package:drift/native.dart';
import 'package:dropit/core/models/smoking_window.dart';
import 'package:dropit/database/database.dart';
import 'package:flutter_test/flutter_test.dart';

/// user_profile exactly as v8 created it; the v9 step touches only it.
const v8UserProfile =
    'CREATE TABLE "user_profile" ("id" INTEGER NOT NULL PRIMARY KEY '
    'AUTOINCREMENT, "cigarettes_per_day" INTEGER NOT NULL DEFAULT 0, '
    '"price_per_pack" REAL NOT NULL DEFAULT 0.0, "currency_code" TEXT NOT '
    "NULL DEFAULT 'EUR', \"cigarettes_per_pack\" INTEGER NOT NULL DEFAULT 0, "
    '"first_cigarrete_minutes" INTEGER NOT NULL DEFAULT 0, "target_date" '
    'INTEGER NULL, "created_at" INTEGER NOT NULL DEFAULT (CAST(strftime('
    "'%s', CURRENT_TIMESTAMP) AS INTEGER)))";

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(
      NativeDatabase.memory(
        setup: (raw) {
          raw.execute(v8UserProfile);
          raw.execute(
            'INSERT INTO user_profile (id, cigarettes_per_day, '
            'first_cigarrete_minutes) VALUES (1, 15, 20)',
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

  test('drops the minutes-until-first-cigarette column', () async {
    final columns = await db
        .customSelect('PRAGMA table_info(user_profile)')
        .get();

    expect(
      columns.map((c) => c.data['name']),
      isNot(contains('first_cigarrete_minutes')),
    );
  });
}

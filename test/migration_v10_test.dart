import 'package:drift/native.dart';
import 'package:dropit/database/database.dart';
import 'package:flutter_test/flutter_test.dart';

/// app_settings as v5 to v9 created it, before the guided tour flag.
const _v9AppSettings =
    'CREATE TABLE "app_settings" ("id" INTEGER NOT NULL PRIMARY KEY '
    'AUTOINCREMENT, "reminders_enabled" INTEGER NOT NULL DEFAULT 0 CHECK '
    '("reminders_enabled" IN (0, 1)), "notifications_enabled" INTEGER NOT '
    'NULL DEFAULT 0 CHECK ("notifications_enabled" IN (0, 1)), '
    '"reminder_time_minutes" INTEGER NOT NULL DEFAULT 1200, "locale_code" '
    'TEXT NULL, "theme_mode" TEXT NULL, "updated_at" INTEGER NOT NULL '
    "DEFAULT (CAST(strftime('%s', CURRENT_TIMESTAMP) AS INTEGER)))";

void main() {
  test('v10 lets existing users see the guided tour once, keeping their '
      'settings', () async {
    final db = AppDatabase(
      NativeDatabase.memory(
        setup: (raw) {
          raw.execute(_v9AppSettings);
          raw.execute(
            "INSERT INTO app_settings (id, theme_mode) VALUES (1, 'dark')",
          );
          raw.execute('PRAGMA user_version = 9');
        },
      ),
    );
    addTearDown(db.close);

    final settings = await db.appSettingsDao.getSettings();

    expect(settings?.themeMode, 'dark');
    expect(settings?.guidedTourSeen, isFalse);
  });
}

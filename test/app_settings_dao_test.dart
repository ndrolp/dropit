import 'package:drift/native.dart';
import 'package:dropit/database/database.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'creates and updates local reminder and notification preferences',
    () async {
      final database = AppDatabase(NativeDatabase.memory());
      addTearDown(database.close);

      expect(await database.appSettingsDao.getSettings(), isNull);

      await database.appSettingsDao.saveSettings(
        remindersEnabled: true,
        notificationsEnabled: false,
        reminderTimeMinutes: 9 * 60,
      );
      var settings = await database.appSettingsDao.getSettings();
      expect(settings?.remindersEnabled, isTrue);
      expect(settings?.notificationsEnabled, isFalse);
      expect(settings?.reminderTimeMinutes, 9 * 60);

      await database.appSettingsDao.saveSettings(
        remindersEnabled: false,
        notificationsEnabled: true,
        reminderTimeMinutes: 18 * 60 + 30,
      );
      settings = await database.appSettingsDao.getSettings();
      expect(settings?.remindersEnabled, isFalse);
      expect(settings?.notificationsEnabled, isTrue);
      expect(settings?.reminderTimeMinutes, 18 * 60 + 30);

      await database.appSettingsDao.saveLocaleCode('fr');
      settings = await database.appSettingsDao.getSettings();
      expect(settings?.localeCode, 'fr');

      await database.appSettingsDao.saveLocaleCode(null);
      settings = await database.appSettingsDao.getSettings();
      expect(settings?.localeCode, isNull);

      await database.appSettingsDao.saveThemeMode('dark');
      settings = await database.appSettingsDao.getSettings();
      expect(settings?.themeMode, 'dark');
    },
  );
}

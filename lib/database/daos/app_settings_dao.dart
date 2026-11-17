import 'package:drift/drift.dart';

import '../database.dart';
import '../tables/app_settings.dart';

part 'app_settings_dao.g.dart';

@DriftAccessor(tables: [AppSettings])
class AppSettingsDao extends DatabaseAccessor<AppDatabase>
    with _$AppSettingsDaoMixin {
  AppSettingsDao(super.db);

  Future<AppSetting?> getSettings() {
    return (select(appSettings)..limit(1)).getSingleOrNull();
  }

  Future<List<AppSetting>> getAllSettings() => select(appSettings).get();

  Future<void> saveSettings({
    required bool remindersEnabled,
    required bool notificationsEnabled,
    required int reminderTimeMinutes,
  }) async {
    final existing = await getSettings();
    if (existing == null) {
      await into(appSettings).insert(
        AppSettingsCompanion.insert(
          remindersEnabled: Value(remindersEnabled),
          notificationsEnabled: Value(notificationsEnabled),
          reminderTimeMinutes: Value(reminderTimeMinutes),
        ),
      );
      return;
    }

    await update(appSettings).replace(
      existing.copyWith(
        remindersEnabled: remindersEnabled,
        notificationsEnabled: notificationsEnabled,
        reminderTimeMinutes: reminderTimeMinutes,
        updatedAt: DateTime.now(),
      ),
    );
  }

  Future<void> saveLocaleCode(String? localeCode) async {
    final existing = await getSettings();
    if (existing == null) {
      await into(appSettings)
          .insert(AppSettingsCompanion.insert(localeCode: Value(localeCode)));
      return;
    }
    await update(appSettings).replace(
      existing.copyWith(
        localeCode: Value(localeCode),
        updatedAt: DateTime.now(),
      ),
    );
  }

  Future<void> saveThemeMode(String? themeMode) async {
    final existing = await getSettings();
    if (existing == null) {
      await into(appSettings)
          .insert(AppSettingsCompanion.insert(themeMode: Value(themeMode)));
      return;
    }
    await update(appSettings).replace(
      existing.copyWith(themeMode: Value(themeMode), updatedAt: DateTime.now()),
    );
  }

  Future<bool> isGuidedTourSeen() async =>
      (await getSettings())?.guidedTourSeen ?? false;

  Future<void> saveGuidedTourSeen(bool seen) async {
    final existing = await getSettings();
    if (existing == null) {
      await into(appSettings)
          .insert(AppSettingsCompanion.insert(guidedTourSeen: Value(seen)));
      return;
    }
    await update(appSettings).replace(
      existing.copyWith(guidedTourSeen: seen, updatedAt: DateTime.now()),
    );
  }
}

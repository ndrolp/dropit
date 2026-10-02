import 'dart:io';

import 'package:drift/drift.dart' as drift;
import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/planed_cigarrete.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

bool shouldSchedulePlanNotification(
  PlanedCigarreteData cigarette,
  DateTime now,
) =>
    cigarette.status == CigarreteStatus.planed &&
    cigarette.planedTime.isAfter(now);

class PlanNotificationService {
  PlanNotificationService._();

  static final instance = PlanNotificationService._();
  static const _channelId = 'planned_cigarettes';
  static const _notificationIdOffset = 1000000;
  static const actionLogCraving = 'log-craving';
  static const actionSmoked = 'smoked';
  static const actionSkipped = 'skipped';
  static const actionDelay = 'delay-15';

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _initialized = false;
  AppDatabase? _database;
  VoidCallback? _onLogCraving;

  Future<void> initializeAndRequestPermissions(
    AppDatabase database, {
    VoidCallback? onLogCraving,
  }) async {
    _database = database;
    _onLogCraving = onLogCraving;
    if (_initialized || !(Platform.isAndroid || Platform.isIOS)) return;

    tz.initializeTimeZones();
    final timezone = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(timezone.identifier));
    final l10n = await _localizations(
      (await database.appSettingsDao.getSettings())?.localeCode,
    );
    await _plugin.initialize(
      settings: InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
          notificationCategories: [
            DarwinNotificationCategory(
              'planned_cigarette',
              actions: [
                DarwinNotificationAction.plain(
                  actionLogCraving,
                  l10n.notificationLogCraving,
                  options: {DarwinNotificationActionOption.foreground},
                ),
                DarwinNotificationAction.plain(
                  actionSmoked,
                  l10n.notificationSmoked,
                  options: {DarwinNotificationActionOption.foreground},
                ),
                DarwinNotificationAction.plain(
                  actionSkipped,
                  l10n.notificationSkipped,
                  options: {DarwinNotificationActionOption.foreground},
                ),
                DarwinNotificationAction.plain(
                  actionDelay,
                  l10n.delay15Minutes,
                  options: {DarwinNotificationActionOption.foreground},
                ),
              ],
            ),
          ],
        ),
      ),
      onDidReceiveNotificationResponse: _onNotificationResponse,
    );
    if (Platform.isAndroid) {
      final android = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      await android?.requestNotificationsPermission();
      await android?.requestExactAlarmsPermission();
    } else {
      final ios = _plugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >();
      await ios?.requestPermissions(alert: true, badge: true, sound: true);
    }
    _initialized = true;
  }

  Future<void> _onNotificationResponse(NotificationResponse response) async {
    final id = _plannedCigaretteId(response.payload);
    final action = response.actionId;
    if (action == actionLogCraving) {
      // Craving intensity must be chosen by the user in the app.
      _onLogCraving?.call();
      return;
    }
    final database = _database;
    if (database == null || id == null || action == null) return;
    final cigarette = await database.planedCigarreteDao.getById(id);
    if (cigarette == null || cigarette.status != CigarreteStatus.planed) return;

    switch (action) {
      case actionSmoked:
        await database.planedCigarreteDao.updatePlanedCigarrete(
          cigarette.copyWith(
            status: CigarreteStatus.smoked,
            actualTime: drift.Value(DateTime.now()),
            actionReason: const drift.Value('notification_smoked'),
          ),
        );
      case actionSkipped:
        await database.planedCigarreteDao.updatePlanedCigarrete(
          cigarette.copyWith(
            status: CigarreteStatus.missed,
            actionReason: const drift.Value('notification_skipped'),
          ),
        );
      case actionDelay:
        await database.planedCigarreteDao.updatePlanedCigarrete(
          cigarette.copyWith(
            planedTime: cigarette.planedTime.add(const Duration(minutes: 15)),
            actionReason: const drift.Value('notification_delayed_15'),
          ),
        );
    }
    await syncPlanNotifications(database);
  }

  int? _plannedCigaretteId(String? payload) {
    const prefix = 'planned-cigarette:';
    return payload != null && payload.startsWith(prefix)
        ? int.tryParse(payload.substring(prefix.length))
        : null;
  }

  Future<void> syncPlanNotifications(AppDatabase database) async {
    if (!_initialized) return;
    final settings = await database.appSettingsDao.getSettings();
    await _plugin.cancelAll();
    if (settings?.notificationsEnabled == false) return;
    final l10n = await _localizations(settings?.localeCode);
    final now = DateTime.now();
    for (final cigarette
        in await database.planedCigarreteDao.getAllPlanedCigarretes()) {
      if (shouldSchedulePlanNotification(cigarette, now)) {
        await _schedule(cigarette, l10n);
      }
    }
  }

  Future<AppLocalizations> _localizations(String? configuredLocale) {
    final code =
        configuredLocale ?? Platform.localeName.split(RegExp('[-_]')).first;
    final supported = {'es', 'en', 'pt', 'fr', 'de'};
    return AppLocalizations.delegate.load(
      Locale(supported.contains(code) ? code : 'en'),
    );
  }

  Future<void> _schedule(
    PlanedCigarreteData cigarette,
    AppLocalizations l10n,
  ) => _plugin.zonedSchedule(
    id: cigarette.id + _notificationIdOffset,
    title: l10n.notificationPlanTitle,
    body: cigarette.notes?.trim().isNotEmpty == true
        ? cigarette.notes
        : l10n.notificationPlanBody,
    scheduledDate: tz.TZDateTime.from(cigarette.planedTime, tz.local),
    notificationDetails: NotificationDetails(
      android: AndroidNotificationDetails(
        _channelId,
        l10n.notificationPlanChannel,
        channelDescription: l10n.notificationPlanChannel,
        importance: Importance.high,
        priority: Priority.high,
        actions: [
          AndroidNotificationAction(
            actionLogCraving,
            l10n.notificationLogCraving,
            showsUserInterface: true,
          ),
          // Foreground actions keep database work in the initialized Flutter
          // isolate; background callbacks need separate platform entry points.
          AndroidNotificationAction(
            actionSmoked,
            l10n.notificationSmoked,
            showsUserInterface: true,
          ),
          AndroidNotificationAction(
            actionSkipped,
            l10n.notificationSkipped,
            showsUserInterface: true,
          ),
          AndroidNotificationAction(
            actionDelay,
            l10n.delay15Minutes,
            showsUserInterface: true,
          ),
        ],
      ),
      iOS: DarwinNotificationDetails(categoryIdentifier: 'planned_cigarette'),
    ),
    androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    payload: 'planned-cigarette:${cigarette.id}',
  );
}

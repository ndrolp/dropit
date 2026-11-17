import 'dart:io';

import 'package:dropit/core/models/planner_advice.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';
import 'package:dropit/domain/smoking_tracker.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

bool shouldSchedulePlanNotification(
  PlannedCigaretteData cigarette,
  DateTime now,
) =>
    cigarette.status == CigaretteStatus.scheduled &&
    cigarette.plannedTime.isAfter(now);

class PlanNotificationService implements PlanNotifications {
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
  SmokingTracker? _tracker;
  VoidCallback? _onLogCraving;

  /// [tracker] handles the smoked / skipped / delay notification actions.
  Future<void> initializeAndRequestPermissions(
    AppDatabase database, {
    required SmokingTracker tracker,
    VoidCallback? onLogCraving,
  }) async {
    _tracker = tracker;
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
    final tracker = _tracker;
    if (tracker == null || id == null || action == null) return;
    final resolution = switch (action) {
      actionSmoked => const Smoked(reason: 'notification_smoked'),
      actionSkipped => const Skipped(reason: 'notification_skipped'),
      actionDelay => const Delayed(15, reason: 'notification_delayed_15'),
      _ => null,
    };
    if (resolution == null) return;
    try {
      await tracker.resolve(id, resolution);
    } on ResolutionRejected catch (rejected) {
      // Already resolved in the app before the notification was tapped.
      debugPrint('$rejected');
    }
  }

  int? _plannedCigaretteId(String? payload) {
    const prefix = 'planned-cigarette:';
    return payload != null && payload.startsWith(prefix)
        ? int.tryParse(payload.substring(prefix.length))
        : null;
  }

  @override
  Future<void> sync(AppDatabase database) async {
    if (!_initialized) return;
    final settings = await database.appSettingsDao.getSettings();
    await _plugin.cancelAll();
    if (settings?.notificationsEnabled == false) return;
    final l10n = await _localizations(settings?.localeCode);
    final now = DateTime.now();
    for (final cigarette
        in await database.plannedCigaretteDao.getAllPlannedCigarettes()) {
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
    PlannedCigaretteData cigarette,
    AppLocalizations l10n,
  ) => _plugin.zonedSchedule(
    id: cigarette.id + _notificationIdOffset,
    title: l10n.notificationPlanTitle,
    body: planNotificationBody(l10n, cigarette.notes),
    scheduledDate: tz.TZDateTime.from(cigarette.plannedTime, tz.local),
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

/// A Planned cigarette's notification text: its localized Advice, or the
/// generic reminder when it has none (or only retired Advice).
String planNotificationBody(AppLocalizations l10n, String? advice) =>
    switch (PlannerAdvice.localize(l10n, advice)) {
      '' => l10n.notificationPlanBody,
      final text => text,
    };

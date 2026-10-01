import 'dart:io';

import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/planed_cigarrete.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

bool shouldSchedulePlanNotification(
  PlanedCigarreteData cigarette,
  DateTime now,
) {
  return cigarette.status == CigarreteStatus.planed &&
      cigarette.planedTime.isAfter(now);
}

class PlanNotificationService {
  PlanNotificationService._();

  static final instance = PlanNotificationService._();

  static const _channelId = 'planned_cigarettes';
  static const _channelName = 'Cigarrillos planificados';
  static const _notificationIdOffset = 1000000;

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  Future<void> initializeAndRequestPermissions() async {
    if (_initialized || !(Platform.isAndroid || Platform.isIOS)) {
      return;
    }

    tz.initializeTimeZones();
    final timezone = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(timezone.identifier));

    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
    );

    if (Platform.isAndroid) {
      final android = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      await android?.requestNotificationsPermission();
      await android?.requestExactAlarmsPermission();
    } else if (Platform.isIOS) {
      final ios = _plugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >();
      await ios?.requestPermissions(alert: true, badge: true, sound: true);
    }

    _initialized = true;
  }

  Future<void> syncPlanNotifications(AppDatabase database) async {
    if (!_initialized) {
      return;
    }

    final settings = await database.appSettingsDao.getSettings();
    await _plugin.cancelAll();
    if (settings?.notificationsEnabled == false) {
      return;
    }

    final now = DateTime.now();
    final cigarettes = await database.planedCigarreteDao
        .getAllPlanedCigarretes();
    for (final cigarette in cigarettes) {
      if (!shouldSchedulePlanNotification(cigarette, now)) {
        continue;
      }
      await _schedule(cigarette);
    }
  }

  Future<void> _schedule(PlanedCigarreteData cigarette) {
    return _plugin.zonedSchedule(
      id: cigarette.id + _notificationIdOffset,
      title: 'Tu próximo cigarrillo planificado',
      body: cigarette.notes?.trim().isNotEmpty == true
          ? cigarette.notes
          : 'Tómate un momento antes de decidir si fumar.',
      scheduledDate: tz.TZDateTime.from(cigarette.planedTime, tz.local),
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          _channelName,
          channelDescription: 'Recordatorios de tu plan diario',
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      payload: 'planned-cigarette:${cigarette.id}',
    );
  }
}

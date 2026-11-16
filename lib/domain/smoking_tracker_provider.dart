import 'package:dropit/core/services/plan_notification_service.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/domain/clock.dart';
import 'package:dropit/domain/smoking_tracker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final smokingTrackerProvider = Provider<SmokingTracker>(
  (ref) => SmokingTracker(
    ref.watch(databaseProvider),
    notifications: PlanNotificationService.instance,
    clock: ref.watch(clockProvider),
  ),
);

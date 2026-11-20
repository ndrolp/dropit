import 'package:dropit/core/services/home_widget_plugin_store.dart';
import 'package:dropit/core/services/home_widget_sync.dart';
import 'package:dropit/core/services/plan_notification_service.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/domain/clock.dart';
import 'package:dropit/domain/smoking_tracker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The home-screen widget, refreshed with the Next cigarette.
final homeWidgetSyncProvider = Provider<HomeWidgetSync>(
  (ref) => HomeWidgetSync(
    const HomeWidgetPluginStore(),
    clock: ref.watch(clockProvider),
  ),
);

/// Everything that follows the plan: notifications and the home-screen
/// widget. Run after any write to the plan or smoking record.
final planSyncsProvider = Provider<PlanNotifications>(
  (ref) => PlanSyncs([
    PlanNotificationService.instance,
    ref.watch(homeWidgetSyncProvider),
  ]),
);

final smokingTrackerProvider = Provider<SmokingTracker>(
  (ref) => SmokingTracker(
    ref.watch(databaseProvider),
    notifications: ref.watch(planSyncsProvider),
    clock: ref.watch(clockProvider),
  ),
);

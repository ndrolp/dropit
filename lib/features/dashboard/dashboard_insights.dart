import 'package:dropit/database/database.dart';
import 'package:dropit/domain/trigger.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';

class DashboardInsights {
  const DashboardInsights({
    required this.pendingTime,
    required this.pendingAdvice,
    required this.topUnplannedTrigger,
    required this.totalUnplanned,
  });

  final DateTime? pendingTime;
  final String? pendingAdvice;
  final Trigger? topUnplannedTrigger;
  final int totalUnplanned;

  bool get hasPendingCigarette => pendingTime != null;
}

DashboardInsights buildDashboardInsights({
  required DateTime now,
  required List<PlannedCigaretteData> todayCigarettes,
  required List<SmokingEventData> allSmokingEvents,
}) {
  final pending =
      todayCigarettes
          .where((cigarette) => cigarette.status == CigaretteStatus.scheduled)
          .toList()
        ..sort(
          (first, second) => first.plannedTime.compareTo(second.plannedTime),
        );
  final triggerCounts = <Trigger, int>{};
  var totalUnplanned = 0;
  for (final event in allSmokingEvents) {
    if (event.planned) {
      continue;
    }
    totalUnplanned++;
    if (event.triggerKind case final trigger?) {
      triggerCounts[trigger] = (triggerCounts[trigger] ?? 0) + 1;
    }
  }
  final topTrigger = triggerCounts.entries.fold<MapEntry<Trigger, int>?>(
    null,
    (current, entry) =>
        current == null || entry.value > current.value ? entry : current,
  );

  return DashboardInsights(
    pendingTime: pending.isEmpty ? null : pending.first.plannedTime,
    pendingAdvice: pending.isEmpty ? null : pending.first.notes,
    topUnplannedTrigger: topTrigger?.key,
    totalUnplanned: totalUnplanned,
  );
}

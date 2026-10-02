import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/planed_cigarrete.dart';

enum AchievementId {
  firstLog,
  firstPlanResolution,
  firstSkip,
  noExtrasDay,
  skips10,
  skips25,
  skips50,
  smokeFreeDay,
  smokeFreeWeek,
  smokeFreeMonth,
  firstCravingLog,
  cravings10,
}

class Achievement {
  const Achievement(this.id, this.unlockedAt);

  final AchievementId id;
  final DateTime? unlockedAt;
  bool get unlocked => unlockedAt != null;
}

List<Achievement> buildRecordsAchievements({
  required DateTime now,
  required List<DailyPlanData> plans,
  required List<PlanedCigarreteData> plannedCigarettes,
  required List<SmokingEventData> smokingEvents,
  required List<CravingEventData> cravings,
}) {
  final byPlan = <int, List<PlanedCigarreteData>>{};
  for (final cigarette in plannedCigarettes) {
    (byPlan[cigarette.planId] ??= []).add(cigarette);
  }
  final unplannedByDay = <DateTime, int>{};
  for (final event in smokingEvents.where((event) => !event.planned)) {
    final day = _day(event.timestampt);
    unplannedByDay[day] = (unplannedByDay[day] ?? 0) + 1;
  }
  final resolved =
      plannedCigarettes
          .where((cigarette) => cigarette.status != CigarreteStatus.planed)
          .toList()
        ..sort((a, b) => a.planedTime.compareTo(b.planedTime));
  final skips =
      plannedCigarettes
          .where((cigarette) => cigarette.status == CigarreteStatus.missed)
          .toList()
        ..sort((a, b) => a.planedTime.compareTo(b.planedTime));
  final smokeFreeDays = <DateTime>[];
  DateTime? firstNoExtrasDay;
  final sortedPlans = [...plans]..sort((a, b) => a.date.compareTo(b.date));
  for (final plan in sortedPlans) {
    final day = _day(plan.date);
    if (day.isAfter(_day(now))) continue;
    final cigarettes = byPlan[plan.id] ?? const [];
    final hasNoExtras = (unplannedByDay[day] ?? 0) == 0;
    if (hasNoExtras && firstNoExtrasDay == null) firstNoExtrasDay = day;
    final isResolved =
        cigarettes.length >= plan.targetCigarettes &&
        cigarettes.every(
          (cigarette) =>
              cigarette.status != CigarreteStatus.planed &&
              cigarette.status != CigarreteStatus.pendingConfirmation,
        );
    final hasNoSmoking = cigarettes.every(
      (cigarette) => cigarette.status != CigarreteStatus.smoked,
    );
    if (isResolved && hasNoSmoking && hasNoExtras) smokeFreeDays.add(day);
  }
  final longestStreak = _longestStreak(smokeFreeDays);
  final sortedSmokingEvents = [...smokingEvents]
    ..sort((a, b) => a.timestampt.compareTo(b.timestampt));
  final firstEvent = sortedSmokingEvents.isEmpty
      ? null
      : sortedSmokingEvents.first.timestampt;
  final sortedCravings = [...cravings]
    ..sort((a, b) => a.timestamp.compareTo(b.timestamp));

  return [
    Achievement(AchievementId.firstLog, firstEvent),
    Achievement(
      AchievementId.firstPlanResolution,
      resolved.isEmpty ? null : resolved.first.planedTime,
    ),
    Achievement(
      AchievementId.firstSkip,
      skips.isEmpty ? null : skips.first.planedTime,
    ),
    Achievement(AchievementId.noExtrasDay, firstNoExtrasDay),
    _skipAchievement(AchievementId.skips10, skips, 10),
    _skipAchievement(AchievementId.skips25, skips, 25),
    _skipAchievement(AchievementId.skips50, skips, 50),
    Achievement(
      AchievementId.smokeFreeDay,
      longestStreak.$1 >= 1 ? longestStreak.$2 : null,
    ),
    Achievement(
      AchievementId.smokeFreeWeek,
      longestStreak.$1 >= 7 ? longestStreak.$2 : null,
    ),
    Achievement(
      AchievementId.smokeFreeMonth,
      longestStreak.$1 >= 30 ? longestStreak.$2 : null,
    ),
    Achievement(
      AchievementId.firstCravingLog,
      sortedCravings.isEmpty ? null : sortedCravings.first.timestamp,
    ),
    Achievement(
      AchievementId.cravings10,
      sortedCravings.length >= 10 ? sortedCravings[9].timestamp : null,
    ),
  ];
}

Achievement _skipAchievement(
  AchievementId id,
  List<PlanedCigarreteData> skips,
  int count,
) =>
    Achievement(id, skips.length >= count ? skips[count - 1].planedTime : null);

(int, DateTime?) _longestStreak(List<DateTime> days) {
  var bestLength = 0;
  DateTime? bestEnd;
  var length = 0;
  DateTime? previous;
  for (final day in days) {
    length = previous != null && day.difference(previous).inDays == 1
        ? length + 1
        : 1;
    if (length > bestLength) {
      bestLength = length;
      bestEnd = day;
    }
    previous = day;
  }
  return (bestLength, bestEnd);
}

DateTime _day(DateTime value) => DateTime(value.year, value.month, value.day);

import 'package:dropit/database/database.dart';
import 'package:dropit/features/statistic/records_achievements.dart';
import 'package:dropit/domain/trigger.dart';
import 'package:dropit/domain/progress_ledger.dart';

class WeeklyReview {
  const WeeklyReview({
    required this.reduction,
    required this.smokeFreeStreak,
    required this.hardestTrigger,
    required this.hardestHour,
    required this.unlockedAchievements,
    required this.recommendation,
  });

  final int reduction;
  final int smokeFreeStreak;
  final Trigger? hardestTrigger;
  final int? hardestHour;
  final int unlockedAchievements;
  final WeeklyRecommendation recommendation;
}

enum WeeklyRecommendation { celebrate, triggerSupport, timeSupport }

WeeklyReview buildWeeklyReview({
  required ProgressLedger ledger,
  required List<SmokingEventData> smokingEvents,
  required List<Achievement> achievements,
}) {
  final week = ledger.lastDays(7);
  final firstDay = week.first.date;
  final end = ledger.today.add(const Duration(days: 1));
  final eventCounts = <Trigger, int>{};
  final hourCounts = <int, int>{};
  for (final event in smokingEvents.where(
    (event) =>
        !event.planned &&
        !event.timestamp.isBefore(firstDay) &&
        event.timestamp.isBefore(end),
  )) {
    if (event.triggerKind case final trigger?) {
      eventCounts[trigger] = (eventCounts[trigger] ?? 0) + 1;
    }
    hourCounts[event.timestamp.hour] =
        (hourCounts[event.timestamp.hour] ?? 0) + 1;
  }
  final trigger = _mostFrequent(eventCounts);
  final hour = _mostFrequent(hourCounts);
  final recommendation = trigger != null
      ? WeeklyRecommendation.triggerSupport
      : hour != null
      ? WeeklyRecommendation.timeSupport
      : WeeklyRecommendation.celebrate;
  return WeeklyReview(
    reduction: ledger.avoided(from: firstDay),
    smokeFreeStreak: ledger.currentStreak,
    hardestTrigger: trigger,
    hardestHour: hour,
    unlockedAchievements: achievements
        .where((achievement) => achievement.unlocked)
        .length,
    recommendation: recommendation,
  );
}

T? _mostFrequent<T>(Map<T, int> counts) => counts.entries
    .fold<MapEntry<T, int>?>(
      null,
      (best, item) => best == null || item.value > best.value ? item : best,
    )
    ?.key;

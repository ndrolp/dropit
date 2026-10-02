import 'package:dropit/database/database.dart';
import 'package:dropit/features/statistic/records_achievements.dart';
import 'package:dropit/features/statistic/records_analytics.dart';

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
  final String? hardestTrigger;
  final int? hardestHour;
  final int unlockedAchievements;
  final WeeklyRecommendation recommendation;
}

enum WeeklyRecommendation { celebrate, triggerSupport, timeSupport }

WeeklyReview buildWeeklyReview({
  required RecordsAnalytics analytics,
  required int baselineCigarettesPerDay,
  required List<SmokingEventData> smokingEvents,
  required List<Achievement> achievements,
}) {
  final eventCounts = <String, int>{};
  final hourCounts = <int, int>{};
  final firstDay = analytics.records.first.date;
  final lastDay = analytics.records.last.date.add(const Duration(days: 1));
  for (final event in smokingEvents.where(
    (event) =>
        !event.planned &&
        !event.timestampt.isBefore(firstDay) &&
        event.timestampt.isBefore(lastDay),
  )) {
    final trigger = event.trigger.trim();
    if (trigger.isNotEmpty) {
      eventCounts[trigger] = (eventCounts[trigger] ?? 0) + 1;
    }
    hourCounts[event.timestampt.hour] =
        (hourCounts[event.timestampt.hour] ?? 0) + 1;
  }
  final trigger = _mostFrequent(eventCounts);
  final hour = _mostFrequent(hourCounts);
  final streak = _currentSmokeFreeStreak(analytics.records);
  final reduction = (baselineCigarettesPerDay * 7 - analytics.totalActualSmoked)
      .clamp(0, baselineCigarettesPerDay * 7);
  final recommendation = trigger != null
      ? WeeklyRecommendation.triggerSupport
      : hour != null
      ? WeeklyRecommendation.timeSupport
      : WeeklyRecommendation.celebrate;
  return WeeklyReview(
    reduction: reduction,
    smokeFreeStreak: streak,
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

int _currentSmokeFreeStreak(List<DailySmokingRecord> records) {
  var streak = 0;
  for (final record in records.reversed) {
    if (record.pendingConfirmation > 0 || record.actualSmoked > 0) break;
    streak++;
  }
  return streak;
}

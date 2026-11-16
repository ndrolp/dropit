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
        !event.timestamp.isBefore(firstDay) &&
        event.timestamp.isBefore(lastDay),
  )) {
    final trigger = event.trigger.trim();
    if (trigger.isNotEmpty) {
      eventCounts[trigger] = (eventCounts[trigger] ?? 0) + 1;
    }
    hourCounts[event.timestamp.hour] =
        (hourCounts[event.timestamp.hour] ?? 0) + 1;
  }
  final trigger = _mostFrequent(eventCounts);
  final hour = _mostFrequent(hourCounts);
  final today = analytics.records.last.date;
  final streak = _currentSmokeFreeStreak(analytics.records, today);
  final reduction = _reductionFromBaseline(
    analytics.records,
    today,
    baselineCigarettesPerDay,
  );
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

/// Consecutive Smoke-free days ending at the most recent one. Today, while
/// still in progress, neither extends nor breaks the streak.
int _currentSmokeFreeStreak(List<DailySmokingRecord> records, DateTime today) {
  var streak = 0;
  for (final record in records.reversed) {
    if (record.date == today &&
        !record.fullyResolved &&
        record.actualSmoked == 0) {
      continue;
    }
    if (!record.smokeFree) break;
    streak++;
  }
  return streak;
}

/// Cigarettes not smoked compared to Baseline, over finished days that had
/// a Daily plan; each day contributes at least zero.
int _reductionFromBaseline(
  List<DailySmokingRecord> records,
  DateTime today,
  int baselineCigarettesPerDay,
) => records
    .where((record) => record.hasPlan && record.date.isBefore(today))
    .fold(
      0,
      (total, record) =>
          total +
          (baselineCigarettesPerDay - record.actualSmoked).clamp(
            0,
            baselineCigarettesPerDay,
          ),
    );

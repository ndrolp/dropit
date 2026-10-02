import 'package:dropit/features/statistic/weekly_review.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class WeeklyReviewCard extends StatelessWidget {
  const WeeklyReviewCard({super.key, required this.review});

  final WeeklyReview review;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final time = review.hardestHour == null
        ? null
        : MaterialLocalizations.of(context)
              .formatTimeOfDay(TimeOfDay(hour: review.hardestHour!, minute: 0));
    final recommendation = switch (review.recommendation) {
      WeeklyRecommendation.celebrate => l10n.weeklyRecommendationCelebrate,
      WeeklyRecommendation.triggerSupport => l10n.weeklyRecommendationTrigger,
      WeeklyRecommendation.timeSupport => l10n.weeklyRecommendationTime,
    };
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.weeklyReview,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            Text(l10n.weeklyReduction(review.reduction)),
            Text(l10n.smokeFreeStreak(review.smokeFreeStreak)),
            if (review.hardestTrigger != null)
              Text(l10n.hardestTrigger(review.hardestTrigger!)),
            if (time != null) Text(l10n.hardestTime(time)),
            Text(l10n.achievementsEarned(review.unlockedAchievements)),
            const SizedBox(height: 12),
            Text(recommendation, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}

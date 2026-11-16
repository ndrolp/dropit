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
    final metrics = [
      l10n.weeklyReduction(review.reduction),
      l10n.smokeFreeStreak(review.smokeFreeStreak),
      if (review.hardestTrigger != null)
        l10n.hardestTrigger(review.hardestTrigger!.label(l10n)),
      if (time != null) l10n.hardestTime(time),
      l10n.achievementsEarned(review.unlockedAchievements),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.weeklyReview, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 6),
        Text(
          recommendation,
          style: Theme.of(context).textTheme.bodyMedium
              ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 10),
        for (var index = 0; index < metrics.length; index++) ...[
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Text(
              metrics[index],
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          if (index < metrics.length - 1)
            Divider(color: Theme.of(context).colorScheme.outlineVariant),
        ],
      ],
    );
  }
}

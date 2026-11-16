import 'package:dropit/app/theme.dart';
import 'package:dropit/core/components/tone_badge.dart';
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
    final pastels = Pastels.of(context);
    final status = StatusColors.of(context);
    final metrics = <(IconData, StatusTone, String)>[
      (
        Icons.trending_down_rounded,
        pastels.mint,
        l10n.weeklyReduction(review.reduction),
      ),
      (
        Icons.local_fire_department_outlined,
        pastels.peach,
        l10n.smokeFreeStreak(review.smokeFreeStreak),
      ),
      if (review.hardestTrigger != null)
        (
          Icons.bolt_rounded,
          status.unplanned,
          l10n.hardestTrigger(review.hardestTrigger!.label(l10n)),
        ),
      if (time != null)
        (Icons.schedule_rounded, pastels.lavender, l10n.hardestTime(time)),
      (
        Icons.emoji_events_outlined,
        pastels.butter,
        l10n.achievementsEarned(review.unlockedAchievements),
      ),
    ];
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CardHeader(
              icon: Icons.calendar_view_week_rounded,
              title: l10n.weeklyReview,
              tone: pastels.sky,
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainer,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(recommendation, style: theme.textTheme.bodyMedium),
            ),
            const SizedBox(height: 8),
            for (final (icon, tone, label) in metrics)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    ToneBadge(icon: icon, tone: tone, size: 30),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(label, style: theme.textTheme.bodyMedium),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

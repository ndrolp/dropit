import 'package:dropit/features/statistic/records_achievements.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class RecordsAchievementsCard extends StatelessWidget {
  const RecordsAchievementsCard({
    super.key,
    required this.achievements,
    required this.skippedCigaretteProgress,
  });

  final List<Achievement> achievements;
  final SkippedCigaretteProgress skippedCigaretteProgress;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final skippedAchievements = achievements
        .where((achievement) => _skipAchievementIds.contains(achievement.id))
        .toList();
    final consistencyAchievements = achievements
        .where(
          (achievement) => _consistencyAchievementIds.contains(achievement.id),
        )
        .toList();
    final awarenessAchievements = achievements
        .where(
          (achievement) => _awarenessAchievementIds.contains(achievement.id),
        )
        .toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer
                    .withValues(alpha: 0.65),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                Icons.emoji_events_outlined,
                size: 18,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              l10n.achievements,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          l10n.achievementsDescription,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 16),
        _SkippedCigaretteProgressSection(
          achievements: skippedAchievements,
          progress: skippedCigaretteProgress,
        ),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 20),
          child: Divider(),
        ),
        Text(
          l10n.achievementConsistency,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        _AchievementGrid(achievements: consistencyAchievements),
        const SizedBox(height: 20),
        Text(
          l10n.achievementAwareness,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        _AchievementGrid(achievements: awarenessAchievements),
      ],
    );
  }
}

String _achievementLabel(AppLocalizations l10n, AchievementId id) =>
    switch (id) {
      AchievementId.firstLog => l10n.achievementFirstLog,
      AchievementId.firstPlanResolution => l10n.achievementFirstPlanResolution,
      AchievementId.planActions5 => l10n.achievementPlanActions(5),
      AchievementId.planActions25 => l10n.achievementPlanActions(25),
      AchievementId.planActions100 => l10n.achievementPlanActions(100),
      AchievementId.firstSkip => l10n.achievementFirstSkip,
      AchievementId.noExtrasDay => l10n.achievementNoExtrasDay,
      AchievementId.noExtras3Days => l10n.achievementNoExtrasStreak(3),
      AchievementId.noExtrasWeek => l10n.achievementNoExtrasStreak(7),
      AchievementId.noExtrasMonth => l10n.achievementNoExtrasStreak(30),
      AchievementId.skips5 => l10n.achievementSkips(5),
      AchievementId.skips10 => l10n.achievementSkips(10),
      AchievementId.skips25 => l10n.achievementSkips(25),
      AchievementId.skips50 => l10n.achievementSkips(50),
      AchievementId.skips100 => l10n.achievementSkips(100),
      AchievementId.skips250 => l10n.achievementSkips(250),
      AchievementId.skips500 => l10n.achievementSkips(500),
      AchievementId.smokeFreeDay => l10n.achievementSmokeFree(1),
      AchievementId.smokeFree3Days => l10n.achievementSmokeFree(3),
      AchievementId.smokeFreeWeek => l10n.achievementSmokeFree(7),
      AchievementId.smokeFree2Weeks => l10n.achievementSmokeFree(14),
      AchievementId.smokeFreeMonth => l10n.achievementSmokeFree(30),
      AchievementId.smokeFree3Months => l10n.achievementSmokeFree(90),
      AchievementId.smokeFreeYear => l10n.achievementSmokeFree(365),
      AchievementId.firstCravingLog => l10n.achievementFirstCraving,
      AchievementId.cravings5 => l10n.achievementCravings(5),
      AchievementId.cravings10 => l10n.achievementCravings(10),
      AchievementId.cravings25 => l10n.achievementCravings(25),
      AchievementId.cravings50 => l10n.achievementCravings(50),
      AchievementId.cravings100 => l10n.achievementCravings(100),
    };

IconData _achievementIcon(AchievementId id) => switch (id) {
  AchievementId.firstLog => Icons.edit_note_outlined,
  AchievementId.firstPlanResolution => Icons.task_alt_outlined,
  AchievementId.planActions5 => Icons.check_circle_outline,
  AchievementId.planActions25 => Icons.checklist_outlined,
  AchievementId.planActions100 => Icons.fact_check_outlined,
  AchievementId.firstSkip => Icons.block_outlined,
  AchievementId.skips5 => Icons.filter_1_outlined,
  AchievementId.skips10 => Icons.filter_2_outlined,
  AchievementId.skips25 => Icons.filter_3_outlined,
  AchievementId.skips50 => Icons.filter_4_outlined,
  AchievementId.skips100 => Icons.filter_5_outlined,
  AchievementId.skips250 => Icons.military_tech_outlined,
  AchievementId.skips500 => Icons.workspace_premium_outlined,
  AchievementId.noExtrasDay => Icons.event_available_outlined,
  AchievementId.noExtras3Days => Icons.date_range_outlined,
  AchievementId.noExtrasWeek => Icons.calendar_view_week_outlined,
  AchievementId.noExtrasMonth => Icons.calendar_month_outlined,
  AchievementId.smokeFreeDay => Icons.air_outlined,
  AchievementId.smokeFree3Days => Icons.eco_outlined,
  AchievementId.smokeFreeWeek => Icons.park_outlined,
  AchievementId.smokeFree2Weeks => Icons.wb_sunny_outlined,
  AchievementId.smokeFreeMonth => Icons.nature_outlined,
  AchievementId.smokeFree3Months => Icons.landscape_outlined,
  AchievementId.smokeFreeYear => Icons.emoji_events_outlined,
  AchievementId.firstCravingLog => Icons.psychology_outlined,
  AchievementId.cravings5 => Icons.self_improvement_outlined,
  AchievementId.cravings10 => Icons.spa_outlined,
  AchievementId.cravings25 => Icons.favorite_border_outlined,
  AchievementId.cravings50 => Icons.insights_outlined,
  AchievementId.cravings100 => Icons.auto_awesome_outlined,
};

const _consistencyAchievementIds = {
  AchievementId.firstPlanResolution,
  AchievementId.planActions5,
  AchievementId.planActions25,
  AchievementId.planActions100,
  AchievementId.noExtrasDay,
  AchievementId.noExtras3Days,
  AchievementId.noExtrasWeek,
  AchievementId.noExtrasMonth,
  AchievementId.smokeFreeDay,
  AchievementId.smokeFree3Days,
  AchievementId.smokeFreeWeek,
  AchievementId.smokeFree2Weeks,
  AchievementId.smokeFreeMonth,
  AchievementId.smokeFree3Months,
  AchievementId.smokeFreeYear,
};

const _awarenessAchievementIds = {
  AchievementId.firstLog,
  AchievementId.firstCravingLog,
  AchievementId.cravings5,
  AchievementId.cravings10,
  AchievementId.cravings25,
  AchievementId.cravings50,
  AchievementId.cravings100,
};

const _skipAchievementIds = {
  AchievementId.firstSkip,
  AchievementId.skips5,
  AchievementId.skips10,
  AchievementId.skips25,
  AchievementId.skips50,
  AchievementId.skips100,
  AchievementId.skips250,
  AchievementId.skips500,
};

class _SkippedCigaretteProgressSection extends StatelessWidget {
  const _SkippedCigaretteProgressSection({
    required this.achievements,
    required this.progress,
  });

  final List<Achievement> achievements;
  final SkippedCigaretteProgress progress;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.emoji_events_outlined, color: colors.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.achievementSkippedCigarettes,
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
                Text(
                  l10n.achievementSkips(progress.skipped),
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: progress.levelProgress,
              minHeight: 8,
              borderRadius: BorderRadius.circular(4),
            ),
            const SizedBox(height: 8),
            Text(
              progress.nextLevel == null
                  ? l10n.achievementTopLevel
                  : l10n.achievementNextLevel(progress.nextLevel!),
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 14),
            _AchievementGrid(achievements: achievements, compact: true),
          ],
        ),
      ),
    );
  }
}

class _AchievementGrid extends StatelessWidget {
  const _AchievementGrid({required this.achievements, this.compact = false});

  final List<Achievement> achievements;
  final bool compact;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final columns = constraints.maxWidth < 280 ? 2 : 3;
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: achievements.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: columns,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: compact ? 1.05 : 1,
        ),
        itemBuilder: (context, index) =>
            _AchievementTile(achievement: achievements[index]),
      );
    },
  );
}

class _AchievementTile extends StatelessWidget {
  const _AchievementTile({required this.achievement});

  final Achievement achievement;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    final unlocked = achievement.unlocked;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: unlocked ? colors.primaryContainer : colors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: unlocked
              ? colors.primary.withValues(alpha: 0.25)
              : colors.outlineVariant,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              _achievementIcon(achievement.id),
              color: unlocked ? colors.onPrimaryContainer : colors.outline,
            ),
            const SizedBox(height: 4),
            Text(
              _achievementLabel(l10n, achievement.id),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: unlocked
                    ? colors.onPrimaryContainer
                    : colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

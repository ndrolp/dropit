import 'package:dropit/features/statistic/records_achievements.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class RecordsAchievementsCard extends StatelessWidget {
  const RecordsAchievementsCard({super.key, required this.achievements});

  final List<Achievement> achievements;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.achievements,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 4),
            Text(
              l10n.achievementsDescription,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 16),
            LayoutBuilder(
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
                    childAspectRatio: 1,
                  ),
                  itemBuilder: (context, index) {
                    final achievement = achievements[index];
                    final unlocked = achievement.unlocked;
                    final colorScheme = Theme.of(context).colorScheme;
                    return DecoratedBox(
                      decoration: BoxDecoration(
                        color: unlocked
                            ? colorScheme.primaryContainer
                            : colorScheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: unlocked
                              ? colorScheme.primary.withValues(alpha: 0.25)
                              : colorScheme.outlineVariant,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              unlocked
                                  ? Icons.workspace_premium_outlined
                                  : Icons.lock_outline,
                              color: unlocked
                                  ? colorScheme.onPrimaryContainer
                                  : colorScheme.outline,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              _label(l10n, achievement.id),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.labelSmall
                                  ?.copyWith(
                                    color: unlocked
                                        ? colorScheme.onPrimaryContainer
                                        : colorScheme.onSurfaceVariant,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  String _label(AppLocalizations l10n, AchievementId id) => switch (id) {
    AchievementId.firstLog => l10n.achievementFirstLog,
    AchievementId.firstPlanResolution => l10n.achievementFirstPlanResolution,
    AchievementId.firstSkip => l10n.achievementFirstSkip,
    AchievementId.noExtrasDay => l10n.achievementNoExtrasDay,
    AchievementId.skips10 => l10n.achievementSkips(10),
    AchievementId.skips25 => l10n.achievementSkips(25),
    AchievementId.skips50 => l10n.achievementSkips(50),
    AchievementId.smokeFreeDay => l10n.achievementSmokeFree(1),
    AchievementId.smokeFreeWeek => l10n.achievementSmokeFree(7),
    AchievementId.smokeFreeMonth => l10n.achievementSmokeFree(30),
    AchievementId.firstCravingLog => l10n.achievementFirstCraving,
    AchievementId.cravings10 => l10n.achievementCravings(10),
  };
}

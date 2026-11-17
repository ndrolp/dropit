import 'package:dropit/app/theme.dart';
import 'package:dropit/core/components/stat_tile.dart';
import 'package:dropit/core/components/tone_badge.dart';
import 'package:dropit/domain/today_snapshot.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class DailyPlanProgressCard extends StatelessWidget {
  const DailyPlanProgressCard({super.key, required this.today});

  final TodaySnapshot today;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final recovery = today.hasRecoveryAllowance;
    if (today.target == 0 && !recovery) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              ToneBadge(
                icon: Icons.emoji_events_outlined,
                tone: Pastels.of(context).butter,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.smokeFreePlanTitle,
                      style: Theme.of(context).textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.smokeFreeDashboardDescription,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }
    final status = StatusColors.of(context);
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CardHeader(
              icon: recovery ? Icons.healing_outlined : Icons.today_rounded,
              title: recovery
                  ? l10n.recoveryAllowanceTitle
                  : l10n.todayPlanProgress,
              tone: recovery
                  ? Pastels.of(context).peach
                  : Pastels.of(context).mint,
              trailing: Text(
                '${today.progressPercent}%',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
            if (recovery) ...[
              const SizedBox(height: 8),
              Text(
                l10n.recoveryAllowanceDescription,
                style: theme.textTheme.bodySmall,
              ),
            ],
            const SizedBox(height: 16),
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: today.progress),
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeOutCubic,
              builder: (context, value, _) =>
                  LinearProgressIndicator(value: value),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.resolvedCigarettes(today.handled, today.planned),
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: StatTile(
                    label: l10n.smoked,
                    value: '${today.smoked}',
                    tone: status.smoked,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: StatTile(
                    label: l10n.skipped,
                    value: '${today.skipped}',
                    tone: status.skipped,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: StatTile(
                    label: l10n.extras,
                    value: '${today.unplanned}',
                    tone: status.unplanned,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: StatTile(
                    label: l10n.pending,
                    value: '${today.remaining}',
                    tone: status.scheduled,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

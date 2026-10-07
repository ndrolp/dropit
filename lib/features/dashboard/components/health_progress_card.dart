import 'package:dropit/features/dashboard/health_progress.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class HealthProgressCard extends StatelessWidget {
  const HealthProgressCard({super.key, required this.progress});

  final HealthProgress progress;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final next = progress.nextMilestone;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.favorite_outline,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  l10n.healthProgress,
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (progress.daysSmokeFree case final days?)
              Text(
                l10n.smokeFreeDays(days),
                style: Theme.of(context).textTheme.titleLarge,
              )
            else
              Text(
                l10n.healthProgressStart,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            const SizedBox(height: 6),
            Text(
              next == null
                  ? l10n.healthProgressLongTerm
                  : _nextText(l10n, next),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }

  String _nextText(AppLocalizations l10n, HealthMilestoneId milestone) =>
      switch (milestone) {
        HealthMilestoneId.firstDay => l10n.healthMilestoneFirstDay,
        HealthMilestoneId.firstWeeks => l10n.healthMilestoneWeeks,
        HealthMilestoneId.firstYear => l10n.healthMilestoneYear,
      };
}

class HealthInspirationCard extends StatelessWidget {
  const HealthInspirationCard({
    super.key,
    required this.daysSmokeFree,
    required this.netSkipped,
  });

  final int? daysSmokeFree;
  final int netSkipped;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final inspiration = switch ((daysSmokeFree, netSkipped)) {
      (final days?, _) when days >= 14 => l10n.healthInspirationWeeks,
      (final days?, _) when days >= 1 => l10n.healthInspirationToday,
      (_, final skipped) when skipped > 0 => l10n.healthInspirationReduction,
      _ => l10n.healthInspirationStart,
    };
    return Semantics(
      liveRegion: true,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.secondaryContainer,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              Icons.auto_awesome_outlined,
              color: Theme.of(context).colorScheme.onSecondaryContainer,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                inspiration,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSecondaryContainer,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

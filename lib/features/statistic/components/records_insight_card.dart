import 'package:dropit/app/theme.dart';
import 'package:dropit/features/statistic/records_analytics.dart';
import 'package:flutter/material.dart';
import 'package:dropit/l10n/app_localizations.dart';

class RecordsInsightCard extends StatelessWidget {
  const RecordsInsightCard({super.key, required this.analytics});

  final RecordsAnalytics analytics;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bestDay = analytics.bestAdherenceDay;
    final hasData = analytics.totalPlanned > 0 || analytics.totalUnplanned > 0;
    if (!hasData) {
      return const SizedBox.shrink();
    }

    final tone = Pastels.of(context).butter;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: tone.fill,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: tone.border),
      ),
      child: DefaultTextStyle.merge(
        style: TextStyle(color: tone.ink),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.lightbulb_outline_rounded, color: tone.ink),
                const SizedBox(width: 8),
                Text(
                  l10n.usefulData,
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(color: tone.ink),
                ),
              ],
            ),
            if (bestDay != null) ...[
              const SizedBox(height: 12),
              Text(
                l10n.bestAdherence(
                  bestDay.adherencePercent,
                  '${bestDay.date.day}/${bestDay.date.month}',
                ),
              ),
            ],
            if (analytics.topUnplannedTrigger != null) ...[
              const SizedBox(height: 8),
              Text(
                l10n.frequentUnplannedTrigger(
                  analytics.topUnplannedTrigger!.label(l10n),
                ),
              ),
            ],
            if (analytics.totalMissed > 0) ...[
              const SizedBox(height: 8),
              Text(l10n.skippedInsight(analytics.totalMissed)),
            ],
          ],
        ),
      ),
    );
  }
}

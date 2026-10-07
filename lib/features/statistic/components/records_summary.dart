import 'package:dropit/app/theme.dart';
import 'package:dropit/features/statistic/records_analytics.dart';
import 'package:flutter/material.dart';
import 'package:dropit/l10n/app_localizations.dart';

class RecordsSummary extends StatelessWidget {
  const RecordsSummary({super.key, required this.analytics});

  final RecordsAnalytics analytics;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.lastSevenDays,
          style: Theme.of(context).textTheme.titleLarge
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _SummaryTile(
                label: l10n.planned,
                value: analytics.totalPlanned.toString(),
                icon: Icons.event_note_outlined,
                color: AppColors.green,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _SummaryTile(
                label: l10n.smoked,
                value: analytics.totalActualSmoked.toString(),
                icon: Icons.smoking_rooms_outlined,
                color: AppColors.coral,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _SummaryTile(
                label: l10n.adherence,
                value: '${analytics.adherencePercent}%',
                icon: Icons.track_changes_outlined,
                color: AppColors.greenDark,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _SummaryTile(
                label: l10n.unplanned,
                value: analytics.totalUnplanned.toString(),
                icon: Icons.add_alert_outlined,
                color: AppColors.coral,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _SummaryTile extends StatelessWidget {
  const _SummaryTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(height: 12),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(color: color, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 2),
          Text(label, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}

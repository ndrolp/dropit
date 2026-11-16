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
    final status = StatusColors.of(context);
    final pastels = Pastels.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.lastSevenDays, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _SummaryTile(
                label: l10n.planned,
                value: analytics.totalPlanned.toString(),
                icon: Icons.event_note_outlined,
                tone: status.scheduled,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _SummaryTile(
                label: l10n.smoked,
                value: analytics.totalActualSmoked.toString(),
                icon: Icons.smoking_rooms_outlined,
                tone: status.smoked,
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
                tone: pastels.mint,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _SummaryTile(
                label: l10n.unplanned,
                value: analytics.totalUnplanned.toString(),
                icon: Icons.add_alert_outlined,
                tone: status.unplanned,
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
    required this.tone,
  });

  final String label;
  final String value;
  final IconData icon;
  final StatusTone tone;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: tone.fill,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: tone.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: tone.ink),
          const SizedBox(height: 12),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(color: tone.ink, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium
                ?.copyWith(color: tone.ink),
          ),
        ],
      ),
    );
  }
}

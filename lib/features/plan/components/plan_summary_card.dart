import 'package:dropit/app/theme.dart';
import 'package:dropit/domain/today_snapshot.dart';
import 'package:dropit/core/components/stat_tile.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:dropit/l10n/app_localizations.dart';

class PlanSummaryCard extends StatelessWidget {
  final TodaySnapshot? today;

  const PlanSummaryCard({super.key, required this.today});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final today = this.today;
    if (today == null) {
      return const SizedBox.shrink();
    }

    final total = today.planned;
    final recovery = today.hasRecoveryAllowance;
    final smoked = today.smoked;
    final missed = today.skipped;
    final extras = today.unplanned;

    final remaining = total - smoked - missed;

    // Same definition as the Today screen: resolved (smoked or skipped)
    // out of the Planned cigarettes on the Daily plan.
    final percentage = today.progressPercent;
    final theme = Theme.of(context);
    final status = StatusColors.of(context);

    final tiles = [
      StatTile(label: l10n.smoked, value: '$smoked', tone: status.smoked),
      StatTile(label: l10n.skipped, value: '$missed', tone: status.skipped),
      StatTile(
        label: l10n.pending,
        value: '$remaining',
        tone: status.scheduled,
      ),
      if (extras > 0)
        StatTile(label: l10n.extras, value: '$extras', tone: status.unplanned),
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _ProgressDonut(
                  smoked: smoked,
                  remaining: remaining,
                  missed: missed,
                  extras: extras,
                  percentage: percentage,
                  status: status,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        recovery
                            ? l10n.recoveryAllowanceTitle
                            : l10n.todayPlanProgress,
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        recovery
                            ? l10n.recoveryAllowanceDescription
                            : l10n.planProgressDescription,
                        style: theme.textTheme.bodySmall,
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceContainer,
                          borderRadius: BorderRadius.circular(99),
                          border: Border.all(
                            color: theme.colorScheme.outlineVariant,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.event_note_rounded,
                              size: 14,
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              '${l10n.planned} · $total',
                              style: theme.textTheme.labelMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                for (final (i, tile) in tiles.indexed) ...[
                  if (i > 0) const SizedBox(width: 8),
                  Expanded(child: tile),
                ],
              ],
            ),
            if (today.target > total) ...[
              const SizedBox(height: 12),
              _WindowTooShortNote(target: today.target),
            ],
          ],
        ),
      ),
    );
  }
}

/// One line telling the user the Smoking window holds fewer Planned
/// cigarettes than the Daily plan's target.
class _WindowTooShortNote extends StatelessWidget {
  const _WindowTooShortNote({required this.target});

  final int target;

  @override
  Widget build(BuildContext context) {
    final tone = Pastels.of(context).butter;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: tone.fill,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: tone.border),
      ),
      child: Row(
        children: [
          Icon(Icons.schedule_rounded, size: 16, color: tone.ink),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              AppLocalizations.of(context)!.smokingWindowTooShort(target),
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: tone.ink),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProgressDonut extends StatelessWidget {
  const _ProgressDonut({
    required this.smoked,
    required this.remaining,
    required this.missed,
    required this.extras,
    required this.percentage,
    required this.status,
  });

  final int smoked;
  final int remaining;
  final int missed;
  final int extras;
  final int percentage;
  final StatusColors status;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    PieChartSectionData section(int value, Color color) => PieChartSectionData(
      value: value.toDouble(),
      title: '',
      radius: 10,
      color: color,
    );

    return SizedBox(
      width: 92,
      height: 92,
      child: Stack(
        alignment: Alignment.center,
        children: [
          PieChart(
            PieChartData(
              sectionsSpace: 2,
              centerSpaceRadius: 34,
              startDegreeOffset: -90,
              sections: [
                if (smoked > 0) section(smoked, status.smoked.solid),
                if (missed > 0) section(missed, status.skipped.solid),
                if (extras > 0) section(extras, status.unplanned.solid),
                if (remaining > 0)
                  section(remaining, theme.colorScheme.surfaceContainerHigh),
              ],
            ),
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
          ),
          Text(
            '$percentage%',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}

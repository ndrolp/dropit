import 'package:dropit/domain/today_snapshot.dart';
import 'package:dropit/features/plan/components/plan_stat_row.dart';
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

    final total = today.cigarettes.length;
    final smoked = today.smoked;
    final missed = today.skipped;
    final extras = today.unplanned;

    final remaining = total - smoked - missed;

    // Same definition as the Today screen: resolved (smoked or skipped)
    // out of the Daily plan's target.
    final percentage = today.progressPercent;
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.todayPlanProgress,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 4),
            Text(
              l10n.planProgressDescription,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 20),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildDonutChart(
                  context: context,
                  smoked: smoked,
                  remaining: remaining,
                  missed: missed,
                  extras: extras,
                  percentage: percentage,
                  completed: l10n.completed,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      PlanStatRow(
                        label: l10n.planned,
                        value: '$total',
                        icon: Icons.event_note,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(height: 8),
                      PlanStatRow(
                        label: l10n.smoked,
                        value: '$smoked',
                        icon: Icons.smoking_rooms,
                        color: colorScheme.error,
                      ),
                      const SizedBox(height: 8),
                      PlanStatRow(
                        label: l10n.pending,
                        value: '$remaining',
                        icon: Icons.schedule,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(height: 8),
                      PlanStatRow(
                        label: l10n.notSmoked,
                        value: '$missed',
                        icon: Icons.check_circle_outline,
                        color: colorScheme.primary,
                      ),
                      if (extras > 0) ...[
                        const SizedBox(height: 8),
                        PlanStatRow(
                          label: l10n.extras,
                          value: '$extras',
                          icon: Icons.add_circle_outline,
                          color: colorScheme.tertiary,
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDonutChart({
    required BuildContext context,
    required int smoked,
    required int remaining,
    required int missed,
    required int extras,
    required int percentage,
    required String completed,
  }) {
    return SizedBox(
      width: 116,
      height: 116,
      child: Stack(
        alignment: Alignment.center,
        children: [
          PieChart(
            PieChartData(
              sectionsSpace: 2,
              centerSpaceRadius: 36,
              startDegreeOffset: -90,
              sections: [
                if (smoked > 0)
                  PieChartSectionData(
                    value: smoked.toDouble(),
                    title: '',
                    radius: 14,
                    color: Theme.of(context).colorScheme.error,
                  ),

                if (remaining > 0)
                  PieChartSectionData(
                    value: remaining.toDouble(),
                    title: '',
                    radius: 14,
                    color: Theme.of(context)
                        .colorScheme
                        .surfaceContainerHighest,
                  ),

                if (missed > 0)
                  PieChartSectionData(
                    value: missed.toDouble(),
                    title: '',
                    radius: 14,
                    color: Theme.of(context).colorScheme.primary,
                  ),

                if (extras > 0)
                  PieChartSectionData(
                    value: extras.toDouble(),
                    title: '',
                    radius: 14,
                    color: Theme.of(context).colorScheme.tertiary,
                  ),
              ],
            ),
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
          ),

          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '$percentage%',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(completed, style: Theme.of(context).textTheme.labelSmall),
            ],
          ),
        ],
      ),
    );
  }
}

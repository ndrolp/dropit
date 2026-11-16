import 'package:dropit/app/theme.dart';
import 'package:dropit/core/components/tone_badge.dart';
import 'package:dropit/core/models/planner_advice.dart';
import 'package:dropit/features/dashboard/dashboard_insights.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class DashboardInsightsCard extends StatelessWidget {
  const DashboardInsightsCard({
    super.key,
    required this.insights,
    required this.now,
  });

  final DashboardInsights insights;
  final DateTime now;

  String _formatTime(DateTime dateTime) {
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final pendingTime = insights.pendingTime;
    final isOverdue = pendingTime != null && pendingTime.isBefore(now);
    final pastels = Pastels.of(context);
    final status = StatusColors.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CardHeader(
              icon: Icons.insights_rounded,
              title: l10n.moreDataToday,
              tone: pastels.sky,
            ),
            if (pendingTime != null) ...[
              const SizedBox(height: 18),
              _InsightRow(
                icon: isOverdue
                    ? Icons.priority_high_outlined
                    : Icons.schedule_outlined,
                title: isOverdue
                    ? l10n.pendingSince(_formatTime(pendingTime))
                    : l10n.nextCigaretteAt(_formatTime(pendingTime)),
                subtitle: PlannerAdvice.localize(l10n, insights.pendingAdvice),
                tone: isOverdue ? status.pending : status.scheduled,
              ),
            ],
            if (insights.topUnplannedTrigger != null) ...[
              const SizedBox(height: 16),
              _InsightRow(
                icon: Icons.local_fire_department_outlined,
                title: l10n.mostFrequentTrigger,
                subtitle: insights.topUnplannedTrigger!.label(l10n),
                tone: status.smoked,
              ),
            ],
            if (insights.totalUnplanned > 0) ...[
              const SizedBox(height: 16),
              _InsightRow(
                icon: Icons.add_alert_outlined,
                title: l10n.unplannedCigarettes(insights.totalUnplanned),
                subtitle: l10n.recordedTotal,
                tone: status.unplanned,
              ),
            ],
            if (insights.daysUntilTarget != null) ...[
              const SizedBox(height: 16),
              _InsightRow(
                icon: Icons.flag_outlined,
                title: insights.daysUntilTarget == 0
                    ? l10n.targetToday
                    : l10n.daysUntilTarget(insights.daysUntilTarget!),
                subtitle: l10n.keepProgress,
                tone: pastels.mint,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _InsightRow extends StatelessWidget {
  const _InsightRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.tone,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final StatusTone tone;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ToneBadge(icon: icon, tone: tone, size: 32),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(fontWeight: FontWeight.w600),
              ),
              if (subtitle?.trim().isNotEmpty ?? false) ...[
                const SizedBox(height: 2),
                Text(subtitle!, style: Theme.of(context).textTheme.bodySmall),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

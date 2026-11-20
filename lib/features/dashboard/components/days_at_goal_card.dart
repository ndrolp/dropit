import 'package:dropit/app/theme.dart';
import 'package:dropit/core/components/tone_badge.dart';
import 'package:dropit/core/models/daily_plan_taper.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

/// Days at Goal for a Reduce Goal, shown where a Quit Goal shows health
/// milestones (see **Day at Goal** in GLOSSARY.md).
class DaysAtGoalCard extends StatelessWidget {
  const DaysAtGoalCard({super.key, required this.goal, required this.days});

  final Goal goal;
  final int days;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CardHeader(
              icon: Icons.flag_outlined,
              title: l10n.daysAtGoal,
              tone: Pastels.of(context).peach,
            ),
            const SizedBox(height: 12),
            Text(
              l10n.daysAtGoalCount(days, goal.cigarettesPerDay),
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 6),
            Text(l10n.daysAtGoalDescription, style: theme.textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}

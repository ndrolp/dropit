import 'package:dropit/database/database.dart';
import 'package:dropit/features/plan/plan_edit_action.dart';
import 'package:dropit/features/plan/components/cigarette_list_item.dart';
import 'package:dropit/features/plan/components/plan_timeline_entry.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class CigarettePlanList extends StatelessWidget {
  const CigarettePlanList({
    super.key,
    required this.cigarettes,
    required this.unplannedEvents,
    required this.loading,
    required this.onAction,
    required this.itemKeys,
  });

  final List<PlannedCigaretteData> cigarettes;
  final List<SmokingEventData> unplannedEvents;
  final bool loading;
  final Future<void> Function(
    PlannedCigaretteData cigarette,
    PlanEditResult action,
  )
  onAction;
  final List<GlobalKey> itemKeys;

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const _PlanLoadingPlaceholder();
    }

    final entries = buildPlanTimelineEntries(
      cigarettes: cigarettes,
      unplannedEvents: unplannedEvents,
    );
    if (entries.isEmpty) {
      return Padding(
        padding: EdgeInsets.all(20),
        child: Center(child: _SmokeFreePlan()),
      );
    }

    return Column(
      children: List.generate(entries.length, (index) {
        final entry = entries[index];
        final isLast = index == entries.length - 1;

        return KeyedSubtree(
          key: itemKeys[index],
          child: switch (entry) {
            PlannedCigaretteTimelineEntry(:final cigarette, :final number) =>
              CigaretteListItem(
                number: number,
                plannedTime: cigarette.plannedTime,
                actualTime: cigarette.actualTime,
                status: cigarette.status,
                notes: cigarette.notes,
                isLast: isLast,
                onAction: (action) {
                  onAction(cigarette, action);
                },
              ),
            UnplannedSmokingTimelineEntry(:final event) =>
              UnplannedSmokingEventListItem(
                smokedAt: event.timestamp,
                trigger: event.trigger,
                notes: event.notes,
                isLast: isLast,
              ),
          },
        );
      }),
    );
  }
}

class _PlanLoadingPlaceholder extends StatelessWidget {
  const _PlanLoadingPlaceholder();

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.surfaceContainerHighest;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        children: List.generate(
          4,
          (index) => Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const SizedBox(width: double.infinity, height: 88),
            ),
          ),
        ),
      ),
    );
  }
}

class _SmokeFreePlan extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: colorScheme.primaryContainer,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.emoji_events_outlined,
            color: colorScheme.onPrimaryContainer,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          l10n.smokeFreePlanTitle,
          style: Theme.of(context).textTheme.titleLarge,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          l10n.smokeFreePlanDescription,
          style: Theme.of(context).textTheme.bodyMedium,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 20),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            _SupportAction(
              icon: Icons.water_drop_outlined,
              label: l10n.smokeFreeHydrate,
            ),
            _SupportAction(
              icon: Icons.air_outlined,
              label: l10n.smokeFreeBreathe,
            ),
            _SupportAction(
              icon: Icons.directions_walk_outlined,
              label: l10n.smokeFreeWalk,
            ),
          ],
        ),
      ],
    );
  }
}

class _SupportAction extends StatelessWidget {
  const _SupportAction({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Chip(avatar: Icon(icon, size: 18), label: Text(label));
  }
}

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

  final List<PlanedCigarreteData> cigarettes;
  final List<SmokingEventData> unplannedEvents;
  final bool loading;
  final Future<void> Function(
    PlanedCigarreteData cigarette,
    PlanEditResult action,
  )
  onAction;
  final List<GlobalKey> itemKeys;

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return Padding(
        padding: EdgeInsets.all(32),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    final entries = buildPlanTimelineEntries(
      cigarettes: cigarettes,
      unplannedEvents: unplannedEvents,
    );
    if (entries.isEmpty) {
      return Padding(
        padding: EdgeInsets.all(32),
        child: Center(
          child: Text(AppLocalizations.of(context)!.noPlanAvailable),
        ),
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
                plannedTime: cigarette.planedTime,
                status: cigarette.status,
                notes: cigarette.notes,
                isLast: isLast,
                onAction: (action) {
                  onAction(cigarette, action);
                },
              ),
            UnplannedSmokingTimelineEntry(:final event) =>
              UnplannedSmokingEventListItem(
                smokedAt: event.timestampt,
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

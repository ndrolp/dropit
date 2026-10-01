import 'package:dropit/database/database.dart';

sealed class PlanTimelineEntry {
  const PlanTimelineEntry();

  DateTime get time;
}

class PlannedCigaretteTimelineEntry extends PlanTimelineEntry {
  const PlannedCigaretteTimelineEntry({
    required this.cigarette,
    required this.number,
  });

  final PlanedCigarreteData cigarette;
  final int number;

  @override
  DateTime get time => cigarette.planedTime;
}

class UnplannedSmokingTimelineEntry extends PlanTimelineEntry {
  const UnplannedSmokingTimelineEntry(this.event);

  final SmokingEventData event;

  @override
  DateTime get time => event.timestampt;
}

List<PlanTimelineEntry> buildPlanTimelineEntries({
  required List<PlanedCigarreteData> cigarettes,
  required List<SmokingEventData> unplannedEvents,
}) {
  final entries = <PlanTimelineEntry>[
    for (var index = 0; index < cigarettes.length; index++)
      PlannedCigaretteTimelineEntry(
        cigarette: cigarettes[index],
        number: index + 1,
      ),
    for (final event in unplannedEvents) UnplannedSmokingTimelineEntry(event),
  ];
  entries.sort((first, second) => first.time.compareTo(second.time));
  return entries;
}

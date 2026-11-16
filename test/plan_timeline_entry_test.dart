import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';
import 'package:dropit/features/plan/components/plan_timeline_entry.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('merges unplanned events into the planned-cigarette timeline', () {
    final date = DateTime(2026, 10, 1);
    final entries = buildPlanTimelineEntries(
      cigarettes: [
        PlannedCigaretteData(
          id: 1,
          planId: 1,
          plannedTime: DateTime(2026, 10, 1, 10),
          status: CigaretteStatus.scheduled,
        ),
      ],
      unplannedEvents: [
        SmokingEventData(
          id: 1,
          timestamp: DateTime(2026, 10, 1, 9),
          trigger: 'Stress',
          notes: 'Meeting ran late',
        ),
        SmokingEventData(
          id: 2,
          timestamp: DateTime(2026, 10, 1, 11),
          trigger: '',
          notes: '',
        ),
      ],
    );

    expect(entries.map((entry) => entry.time), [
      date.add(const Duration(hours: 9)),
      date.add(const Duration(hours: 10)),
      date.add(const Duration(hours: 11)),
    ]);
    expect(entries[0], isA<UnplannedSmokingTimelineEntry>());
    expect(entries[1], isA<PlannedCigaretteTimelineEntry>());
    expect(entries[2], isA<UnplannedSmokingTimelineEntry>());
  });
}

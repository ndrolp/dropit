import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/planed_cigarrete.dart';
import 'package:dropit/features/plan/components/plan_timeline_entry.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('merges unplanned events into the planned-cigarette timeline', () {
    final date = DateTime(2026, 10, 1);
    final entries = buildPlanTimelineEntries(
      cigarettes: [
        PlanedCigarreteData(
          id: 1,
          planId: 1,
          planedTime: DateTime(2026, 10, 1, 10),
          status: CigarreteStatus.planed,
        ),
      ],
      unplannedEvents: [
        SmokingEventData(
          id: 1,
          timestampt: DateTime(2026, 10, 1, 9),
          planned: false,
          trigger: 'Stress',
          notes: 'Meeting ran late',
        ),
        SmokingEventData(
          id: 2,
          timestampt: DateTime(2026, 10, 1, 11),
          planned: false,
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

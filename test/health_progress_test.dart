import 'package:dropit/features/dashboard/health_progress.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('uses a reached quit date for health milestones', () {
    final progress = buildHealthProgress(
      now: DateTime(2026, 10, 7, 12),
      targetDate: DateTime(2026, 9, 24),
      smokeFreePlanDates: const [],
    );

    expect(progress.daysSmokeFree, 14);
    expect(
      progress.completedMilestones,
      contains(HealthMilestoneId.firstWeeks),
    );
    expect(progress.nextMilestone, HealthMilestoneId.firstYear);
  });

  test('falls back to the first smoke-free plan date', () {
    final progress = buildHealthProgress(
      now: DateTime(2026, 10, 7),
      targetDate: DateTime(2026, 11, 1),
      smokeFreePlanDates: [DateTime(2026, 10, 4), DateTime(2026, 10, 6)],
    );

    expect(progress.daysSmokeFree, 4);
  });
}

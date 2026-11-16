import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';
import 'package:dropit/features/dashboard/dashboard_insights.dart';
import 'package:dropit/domain/trigger.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('derives pending plan, trigger pattern, and target countdown', () {
    final now = DateTime(2026, 10, 1, 10);
    final insights = buildDashboardInsights(
      now: now,
      todayCigarettes: [
        PlannedCigaretteData(
          id: 1,
          planId: 1,
          plannedTime: DateTime(2026, 10, 1, 9),
          status: CigaretteStatus.scheduled,
          notes: 'Espera 10 minutos.',
        ),
        PlannedCigaretteData(
          id: 2,
          planId: 1,
          plannedTime: DateTime(2026, 10, 1, 11),
          status: CigaretteStatus.scheduled,
        ),
      ],
      allSmokingEvents: [
        SmokingEventData(id: 1, timestamp: now, trigger: 'stress', notes: ''),
        SmokingEventData(id: 2, timestamp: now, trigger: 'stress', notes: ''),
        SmokingEventData(
          id: 3,
          timestamp: now,
          plannedCigaretteId: 1,
          trigger: 'coffee',
          notes: '',
        ),
      ],
      targetDate: DateTime(2026, 10, 6),
    );

    expect(insights.pendingTime, DateTime(2026, 10, 1, 9));
    expect(insights.pendingAdvice, 'Espera 10 minutos.');
    expect(insights.totalUnplanned, 2);
    expect(insights.topUnplannedTrigger, Trigger.stress);
    expect(insights.daysUntilTarget, 5);
  });
}

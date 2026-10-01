import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/planed_cigarrete.dart';
import 'package:dropit/features/dashboard/dashboard_insights.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('derives pending plan, trigger pattern, and target countdown', () {
    final now = DateTime(2026, 10, 1, 10);
    final insights = buildDashboardInsights(
      now: now,
      todayCigarettes: [
        PlanedCigarreteData(
          id: 1,
          planId: 1,
          planedTime: DateTime(2026, 10, 1, 9),
          status: CigarreteStatus.planed,
          notes: 'Espera 10 minutos.',
        ),
        PlanedCigarreteData(
          id: 2,
          planId: 1,
          planedTime: DateTime(2026, 10, 1, 11),
          status: CigarreteStatus.planed,
        ),
      ],
      allSmokingEvents: [
        SmokingEventData(
          id: 1,
          timestampt: now,
          planned: false,
          trigger: 'Estrés',
          notes: '',
        ),
        SmokingEventData(
          id: 2,
          timestampt: now,
          planned: false,
          trigger: 'Estrés',
          notes: '',
        ),
        SmokingEventData(
          id: 3,
          timestampt: now,
          planned: true,
          trigger: 'Café',
          notes: '',
        ),
      ],
      targetDate: DateTime(2026, 10, 6),
    );

    expect(insights.pendingTime, DateTime(2026, 10, 1, 9));
    expect(insights.pendingAdvice, 'Espera 10 minutos.');
    expect(insights.totalUnplanned, 2);
    expect(insights.topUnplannedTrigger, 'Estrés');
    expect(insights.daysUntilTarget, 5);
  });
}

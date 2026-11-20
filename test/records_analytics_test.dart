import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/daily_plan.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';
import 'package:dropit/domain/progress_ledger.dart';
import 'package:dropit/features/statistic/records_analytics.dart';
import 'package:dropit/domain/trigger.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime(2026, 10, 7, 12);
  final today = DateTime(2026, 10, 7);

  test(
    'compares planned and actual smoking without double-counting planned logs',
    () {
      final analytics = analyticsFrom(
        now: now,
        plans: [
          DailyPlanData(
            id: 1,
            date: today,
            status: Status.inProgress,
            targetCigarettes: 3,
            restarted: false,
          ),
        ],
        plannedCigarettes: [
          PlannedCigaretteData(
            id: 1,
            planId: 1,
            plannedTime: today.add(const Duration(hours: 8)),
            status: CigaretteStatus.smoked,
          ),
          PlannedCigaretteData(
            id: 2,
            planId: 1,
            plannedTime: today.add(const Duration(hours: 10)),
            status: CigaretteStatus.skipped,
          ),
        ],
        smokingEvents: [
          SmokingEventData(
            id: 1,
            timestamp: today.add(const Duration(hours: 8)),
            plannedCigaretteId: 1,
            trigger: 'habit',
            notes: '',
          ),
          SmokingEventData(
            id: 2,
            timestamp: today.add(const Duration(hours: 11)),
            trigger: 'stress',
            notes: '',
          ),
        ],
      );

      expect(analytics.totalPlanned, 2);
      expect(analytics.totalPlannedSmoked, 1);
      expect(analytics.totalUnplanned, 1);
      expect(analytics.totalActualSmoked, 2);
      expect(analytics.totalMissed, 1);
      expect(analytics.adherencePercent, 50);
      expect(analytics.topUnplannedTrigger, Trigger.stress);
    },
  );

  test('excludes unconfirmed cigarettes from adherence and skipped totals', () {
    final analytics = analyticsFrom(
      now: now,
      plans: [
        DailyPlanData(
          id: 1,
          date: today,
          status: Status.inProgress,
          targetCigarettes: 3,
          restarted: false,
        ),
      ],
      plannedCigarettes: [
        PlannedCigaretteData(
          id: 1,
          planId: 1,
          plannedTime: today.add(const Duration(hours: 8)),
          status: CigaretteStatus.smoked,
        ),
        PlannedCigaretteData(
          id: 2,
          planId: 1,
          plannedTime: today.add(const Duration(hours: 10)),
          status: CigaretteStatus.pendingConfirmation,
        ),
        PlannedCigaretteData(
          id: 3,
          planId: 1,
          plannedTime: today.add(const Duration(hours: 12)),
          status: CigaretteStatus.skipped,
        ),
      ],
      smokingEvents: const [],
    );

    expect(analytics.totalPendingConfirmation, 1);
    expect(analytics.totalConfirmedPlanned, 2);
    expect(analytics.totalMissed, 1);
    expect(analytics.adherencePercent, 50);
  });

  test('returns a complete seven-day window and ignores older records', () {
    final analytics = analyticsFrom(
      now: now,
      plans: [
        DailyPlanData(
          id: 1,
          date: today.subtract(const Duration(days: 7)),
          status: Status.completed,
          targetCigarettes: 10,
          restarted: false,
        ),
      ],
      plannedCigarettes: const [],
      smokingEvents: const [],
    );

    expect(analytics.records, hasLength(7));
    expect(analytics.records.first.date, DateTime(2026, 10, 1));
    expect(analytics.records.last.date, today);
    expect(analytics.totalPlanned, 0);
  });

  test('marks which days had a Daily plan and what is still Scheduled', () {
    final analytics = analyticsFrom(
      now: now,
      plans: [
        DailyPlanData(
          id: 1,
          date: today,
          status: Status.inProgress,
          targetCigarettes: 2,
          restarted: false,
        ),
      ],
      plannedCigarettes: [
        PlannedCigaretteData(
          id: 1,
          planId: 1,
          plannedTime: today.add(const Duration(hours: 15)),
          status: CigaretteStatus.scheduled,
        ),
      ],
      smokingEvents: const [],
    );

    final todayRecord = analytics.records.last;
    expect(todayRecord.hasPlan, isTrue);
    expect(todayRecord.scheduled, 1);
    expect(todayRecord.fullyResolved, isFalse);
    expect(analytics.records.first.hasPlan, isFalse);
    expect(analytics.records.first.smokeFree, isFalse);
  });
}

RecordsAnalytics analyticsFrom({
  required DateTime now,
  required List<DailyPlanData> plans,
  required List<PlannedCigaretteData> plannedCigarettes,
  required List<SmokingEventData> smokingEvents,
}) => buildRecordsAnalytics(
  ledger: buildProgressLedger(
    now: now,
    plans: plans,
    plannedCigarettes: plannedCigarettes,
    smokingEvents: smokingEvents,
    profile: null,
  ),
  smokingEvents: smokingEvents,
);

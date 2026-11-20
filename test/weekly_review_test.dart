import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/daily_plan.dart';
import 'package:dropit/domain/progress_ledger.dart';
import 'package:dropit/features/statistic/weekly_review.dart';
import 'package:dropit/domain/trigger.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final today = DateTime(2026, 10, 10);

  test('reads reduction and streak from the ledger and finds the hardest '
      'unplanned trigger and hour this week', () {
    final plans = [
      for (var back = 3; back >= 0; back--)
        DailyPlanData(
          id: back + 1,
          date: today.subtract(Duration(days: back)),
          status: Status.inProgress,
          targetCigarettes: 0,
          restarted: false,
        ),
    ];
    SmokingEventData smoke(
      int id,
      DateTime at,
      String trigger, {
      int? planned,
    }) => SmokingEventData(
      id: id,
      timestamp: at,
      plannedCigaretteId: planned,
      trigger: trigger,
      notes: '',
    );
    final events = [
      smoke(1, today.subtract(const Duration(days: 2, hours: -21)), 'stress'),
      smoke(2, today.subtract(const Duration(days: 9)), 'coffee'),
      smoke(
        3,
        today.subtract(const Duration(days: 1, hours: -9)),
        'coffee',
        planned: 1,
      ),
    ];
    final ledger = buildProgressLedger(
      now: today.add(const Duration(hours: 12)),
      plans: plans,
      plannedCigarettes: const [],
      smokingEvents: events,
      profile: null,
    );

    final review = buildWeeklyReview(
      ledger: ledger,
      smokingEvents: events,
      achievements: const [],
    );

    expect(
      review.reduction,
      ledger.avoided(from: ledger.lastDays(7).first.date),
    );
    expect(review.smokeFreeStreak, ledger.currentStreak);
    expect(review.hardestTrigger, Trigger.stress);
    expect(review.hardestHour, 21);
    expect(review.recommendation, WeeklyRecommendation.triggerSupport);
  });
}

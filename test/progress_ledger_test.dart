import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/daily_plan.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';
import 'package:dropit/domain/progress_ledger.dart';
import 'package:dropit/features/dashboard/health_progress.dart';
import 'package:flutter_test/flutter_test.dart';

/// A small history builder: one Daily plan per [day] call, Planned
/// cigarettes and Smoking events on it, all relative to [today].
class History {
  History(this.today);

  final DateTime today;
  final plans = <DailyPlanData>[];
  final cigarettes = <PlannedCigaretteData>[];
  final events = <SmokingEventData>[];

  DateTime ago(int days, [int hour = 12]) =>
      DateTime(today.year, today.month, today.day - days, hour);

  void day(
    int daysAgo, {
    int target = 4,
    int smoked = 0,
    int skipped = 0,
    int scheduled = 0,
    int pending = 0,
    int unplanned = 0,
  }) {
    final planId = plans.length + 1;
    plans.add(
      DailyPlanData(
        id: planId,
        date: ago(daysAgo, 0),
        status: Status.inProgress,
        targetCigarettes: target,
        restarted: false,
      ),
    );
    void add(CigaretteStatus status, int count) {
      for (var i = 0; i < count; i++) {
        final id = cigarettes.length + 1;
        cigarettes.add(
          PlannedCigaretteData(
            id: id,
            planId: planId,
            plannedTime: ago(daysAgo, 8 + i),
            status: status,
          ),
        );
        if (status == CigaretteStatus.smoked) smoke(daysAgo, plannedId: id);
      }
    }

    add(CigaretteStatus.smoked, smoked);
    add(CigaretteStatus.skipped, skipped);
    add(CigaretteStatus.scheduled, scheduled);
    add(CigaretteStatus.pendingConfirmation, pending);
    for (var i = 0; i < unplanned; i++) {
      smoke(daysAgo);
    }
  }

  void smoke(int daysAgo, {int hour = 20, int? plannedId}) => events.add(
    SmokingEventData(
      id: events.length + 1,
      timestamp: ago(daysAgo, hour),
      plannedCigaretteId: plannedId,
      trigger: '',
      notes: '',
    ),
  );

  ProgressLedger ledger({
    DateTime? now,
    int baseline = 10,
    double pricePerPack = 6,
    int goal = 0,
  }) => buildProgressLedger(
    now: now ?? today.add(const Duration(hours: 12)),
    plans: plans,
    plannedCigarettes: cigarettes,
    smokingEvents: events,
    profile: UserProfileData(
      id: 1,
      cigarettesPerDay: baseline,
      pricePerPack: pricePerPack,
      currencyCode: 'EUR',
      cigarettesPerPack: 20,
      firstCigaretteMinute: 8 * 60,
      lastCigaretteMinute: 22 * 60 + 30,
      taperPace: 'normal',
      goalCigarettes: goal,
      createdAt: today,
    ),
  );
}

void main() {
  final today = DateTime(2026, 10, 10);
  late History h;
  setUp(() => h = History(today));

  group('Savings', () {
    test('count Baseline minus Smoking events on finished tracked days', () {
      h
        ..day(3, smoked: 2, skipped: 2) // 10 - 2 = 8
        ..day(2, smoked: 1, unplanned: 2, skipped: 3) // 10 - 3 = 7
        ..day(0, scheduled: 4); // today: not finished

      final ledger = h.ledger();

      expect(ledger.avoided(), 15);
      expect(ledger.savings(), closeTo(15 * 0.3, 1e-9));
      expect(ledger.day(h.ago(1)).avoided, 0, reason: 'no plan that day');
    });

    test('wait until a day has no Pending confirmations', () {
      h
        ..day(2, smoked: 1, pending: 3)
        ..day(1, skipped: 4);

      final ledger = h.ledger();
      expect(ledger.day(h.ago(2)).avoided, 0);
      expect(ledger.avoided(), 10);
    });

    test('never go below zero on a day over Baseline', () {
      h.day(1, smoked: 4, unplanned: 9);

      expect(h.ledger().avoided(), 0);
    });

    test('ignore smokes and days before the first Daily plan', () {
      h
        ..smoke(5)
        ..day(2, skipped: 4);

      final ledger = h.ledger();
      expect(ledger.avoided(), 10);
      expect(ledger.day(h.ago(5)).hasPlan, isFalse);
    });

    test('can be limited to a range', () {
      h
        ..day(9, skipped: 4)
        ..day(1, skipped: 4);

      expect(h.ledger().avoided(from: h.ago(6)), 10);
    });
  });

  group('Smoke-free since', () {
    test('is null while the latest Daily plan allows cigarettes', () {
      h
        ..day(2, target: 0)
        ..day(0, target: 2, scheduled: 2);

      expect(h.ledger().smokeFreeSince, isNull);
    });

    test('is the last smoke once on a zero-target plan', () {
      h
        ..day(3, smoked: 1)
        ..day(2, target: 0)
        ..day(0, target: 0);

      expect(h.ledger().smokeFreeSince, h.ago(3, 20));
    });

    test('resets on a relapse', () {
      h
        ..day(5, smoked: 1)
        ..day(3, target: 0)
        ..day(0, target: 0, unplanned: 1);

      expect(h.ledger().smokeFreeSince, h.ago(0, 20));
    });

    test('starts with the zero-target run if the user never smoked', () {
      h
        ..day(4, target: 2, skipped: 2)
        ..day(2, target: 0)
        ..day(1, target: 0)
        ..day(0, target: 0);

      expect(h.ledger().smokeFreeSince, h.ago(2, 0));
    });

    test('never starts with a Reduce Goal', () {
      h
        ..day(3, smoked: 1)
        ..day(2, target: 0)
        ..day(0, target: 0);

      expect(h.ledger(goal: 5).smokeFreeSince, isNull);
    });

    test('drives health milestones in full 24-hour periods', () {
      final since = DateTime(2026, 10, 1, 20);

      expect(
        buildHealthProgress(
          now: since.add(const Duration(hours: 23)),
          smokeFreeSince: since,
        ).daysSmokeFree,
        0,
      );
      final twoWeeks = buildHealthProgress(
        now: since.add(const Duration(days: 14)),
        smokeFreeSince: since,
      );
      expect(twoWeeks.daysSmokeFree, 14);
      expect(twoWeeks.completedMilestones, [
        HealthMilestoneId.firstDay,
        HealthMilestoneId.firstWeeks,
      ]);
      expect(
        buildHealthProgress(now: since, smokeFreeSince: null).daysSmokeFree,
        isNull,
      );
    });
  });

  group('Days at Goal', () {
    test('count finished, fully resolved days at or under the Goal\'s '
        'N', () {
      h
        ..day(5, target: 6, smoked: 5)
        ..day(4, target: 6, smoked: 4, unplanned: 2)
        ..day(3, target: 6, smoked: 5, unplanned: 1)
        ..day(2, target: 6, smoked: 2, pending: 1)
        ..day(1, target: 6, smoked: 0, skipped: 6)
        ..day(0, target: 6, smoked: 1, scheduled: 5);

      expect(h.ledger(goal: 5).daysAtGoal, 2);
    });

    test('ignore days without a Daily plan', () {
      h
        ..day(3, target: 6, smoked: 5)
        ..day(1, target: 6, smoked: 5);

      expect(h.ledger(goal: 5).daysAtGoal, 2);
    });
  });

  group('Planned totals', () {
    test('count Planned cigarettes on the plan, not the target', () {
      h
        ..day(1, target: 19, smoked: 2, skipped: 2)
        ..day(0, target: 0, skipped: 1, scheduled: 1); // Recovery allowance

      final ledger = h.ledger();
      final short = ledger.day(h.ago(1));
      expect(short.planned, 4);
      expect(short.adherencePercent, 50);
      expect(ledger.day(h.ago(0)).planned, 2);
    });
  });

  group('Smoke-free days and streaks', () {
    test('days without a Daily plan are never smoke-free', () {
      h.day(0, target: 0);

      final ledger = h.ledger();
      expect(ledger.day(h.ago(1)).smokeFree, isFalse);
      expect(ledger.currentStreak, 1);
    });

    test('today in progress neither extends nor breaks the streak', () {
      h
        ..day(3, skipped: 4)
        ..day(2, skipped: 4)
        ..day(1, skipped: 4)
        ..day(0, scheduled: 4);

      expect(h.ledger().currentStreak, 3);
    });

    test('a smoke today breaks the streak before the day is resolved', () {
      h
        ..day(1, skipped: 4)
        ..day(0, unplanned: 1, scheduled: 4);

      expect(h.ledger().currentStreak, 0);
    });

    test('a Pending confirmation or a smoke breaks the streak', () {
      h
        ..day(3, skipped: 4)
        ..day(2, pending: 1, skipped: 3)
        ..day(1, skipped: 4)
        ..day(0, skipped: 4);

      expect(h.ledger().currentStreak, 2);
    });

    test('longest streak and first passing day', () {
      h
        ..day(6, skipped: 4)
        ..day(5, skipped: 4)
        ..day(4, skipped: 4)
        ..day(3, smoked: 1, skipped: 3)
        ..day(2, skipped: 4)
        ..day(1, skipped: 4)
        ..day(0, scheduled: 4);

      final ledger = h.ledger();
      expect(ledger.longestStreak((d) => d.smokeFree), (3, h.ago(4, 0)));
      expect(ledger.firstDay((d) => d.smokeFree), h.ago(6, 0));
    });
  });

  test('lastDays covers the window ending today, oldest first', () {
    h.day(1, skipped: 4);

    final week = h.ledger().lastDays(7);

    expect(week, hasLength(7));
    expect(week.first.date, h.ago(6, 0));
    expect(week.last.date, h.ago(0, 0));
    expect(week[5].hasPlan, isTrue);
  });
}

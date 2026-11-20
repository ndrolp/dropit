import 'package:dropit/core/models/daily_plan_taper.dart';
import 'package:dropit/core/models/plan_restart.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Plan restart target', () {
    test('is the 7-day average of Smoking events, rounded up', () {
      // 22 Smoking events over 7 days: 3.14 a day.
      expect(
        planRestartTarget(smokedPerDay: [4, 3, 3, 3, 3, 3, 3], baseline: 20),
        4,
      );
    });

    test('counts days without Smoking events in the average', () {
      expect(
        planRestartTarget(smokedPerDay: [0, 0, 0, 0, 0, 0, 7], baseline: 20),
        1,
      );
    });

    test('is capped at Baseline', () {
      expect(
        planRestartTarget(smokedPerDay: List.filled(7, 30), baseline: 20),
        20,
      );
    });

    test('is never below the Goal', () {
      expect(
        planRestartTarget(
          smokedPerDay: [1, 0, 0, 0, 0, 0, 0],
          baseline: 20,
          goal: const Goal.reduceTo(5),
        ),
        5,
      );
    });
  });

  group('Plan restart suggestion', () {
    /// A day of the last 7 on a Daily plan at [target] with [smoked]
    /// Smoking events; a null target is a day without a Daily plan.
    RecentDay day(int? target, int smoked) =>
        RecentDay(target: target, smoked: smoked);

    test('appears after 3 lapse days in the last 7 on a zero-target '
        'plan', () {
      expect(
        suggestsPlanRestart([
          day(0, 0),
          day(0, 2),
          day(0, 0),
          day(0, 1),
          day(0, 0),
          day(0, 4),
          day(0, 0),
        ]),
        isTrue,
      );
    });

    test('does not appear after only 2 lapse days', () {
      expect(
        suggestsPlanRestart([
          day(0, 0),
          day(0, 2),
          day(0, 0),
          day(0, 1),
          day(0, 0),
          day(0, 0),
          day(0, 0),
        ]),
        isFalse,
      );
    });

    test('a day over a non-zero target is not a lapse day', () {
      expect(
        suggestsPlanRestart([
          day(0, 1),
          day(0, 1),
          day(1, 5),
          day(1, 5),
          day(null, 5),
          day(1, 1),
          day(1, 1),
        ]),
        isFalse,
      );
    });

    test('does not appear once today\'s plan is no longer zero-target', () {
      expect(
        suggestsPlanRestart([
          day(2, 0),
          day(0, 2),
          day(0, 1),
          day(0, 4),
          day(0, 0),
          day(0, 0),
          day(0, 0),
        ]),
        isFalse,
      );
    });
  });
}

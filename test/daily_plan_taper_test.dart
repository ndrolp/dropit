import 'package:dropit/core/models/daily_plan_taper.dart';
import 'package:flutter_test/flutter_test.dart';

/// A fully resolved day at [target] on which [smoked] Smoking events fell
/// (by default, exactly the target).
PreviousDailyPlan day(int target, {int? smoked}) =>
    PreviousDailyPlan(target: target, smoked: smoked ?? target);

void main() {
  test('first Daily plan is Baseline minus the step', () {
    expect(taperedTarget(baseline: 20, fagerstromScore: 7), 19);
  });

  group('normal pace (the default)', () {
    test('holds the target until 3 On-target days in a row', () {
      expect(
        taperedTarget(
          baseline: 20,
          fagerstromScore: 4,
          previousPlans: [day(15), day(15)],
        ),
        15,
      );
    });

    test('steps down after 3 On-target days in a row', () {
      expect(
        taperedTarget(
          baseline: 20,
          fagerstromScore: 4,
          previousPlans: [day(15, smoked: 12), day(15), day(15, smoked: 0)],
        ),
        13,
      );
    });

    test('a day over target resets the run', () {
      expect(
        taperedTarget(
          baseline: 20,
          fagerstromScore: 4,
          previousPlans: [day(15), day(15), day(15, smoked: 16), day(15)],
        ),
        15,
      );
    });

    test('an unresolved day pauses the run, neither counting nor '
        'resetting it', () {
      const unresolvedOver = PreviousDailyPlan(
        target: 15,
        smoked: 20,
        resolved: false,
      );
      expect(
        taperedTarget(
          baseline: 20,
          fagerstromScore: 4,
          previousPlans: [day(15), unresolvedOver, day(15)],
        ),
        15,
      );
      expect(
        taperedTarget(
          baseline: 20,
          fagerstromScore: 4,
          previousPlans: [day(15), unresolvedOver, day(15), day(15)],
        ),
        13,
      );
    });

    test('counts only On-target days since the last step down', () {
      expect(
        taperedTarget(
          baseline: 20,
          fagerstromScore: 4,
          previousPlans: [day(13), day(13), day(15), day(15), day(15)],
        ),
        13,
      );
    });
  });

  test('a Plan restart starts a fresh run, even at the previous '
      'target', () {
    const restart = PreviousDailyPlan(target: 15, smoked: 15, restarted: true);
    expect(
      taperedTarget(
        baseline: 20,
        fagerstromScore: 4,
        previousPlans: [day(15), restart, day(15), day(15)],
      ),
      15,
    );
    expect(
      taperedTarget(
        baseline: 20,
        fagerstromScore: 4,
        previousPlans: [day(15), day(15), restart, day(15)],
      ),
      13,
    );
  });

  test('gentle pace steps down after 5 On-target days in a row', () {
    int target(int days) => taperedTarget(
      baseline: 20,
      fagerstromScore: 4,
      pace: TaperPace.gentle,
      previousPlans: List.filled(days, day(15)),
    );
    expect(target(4), 15);
    expect(target(5), 13);
  });

  test('fast pace steps down after every On-target day and holds after a '
      'day over target', () {
    expect(
      taperedTarget(
        baseline: 20,
        fagerstromScore: 4,
        pace: TaperPace.fast,
        previousPlans: [day(15), day(17, smoked: 20)],
      ),
      13,
    );
    expect(
      taperedTarget(
        baseline: 20,
        fagerstromScore: 4,
        pace: TaperPace.fast,
        previousPlans: [day(15, smoked: 16)],
      ),
      15,
    );
  });

  test('never rises, whatever happened on earlier days', () {
    expect(
      taperedTarget(
        baseline: 20,
        fagerstromScore: 4,
        previousPlans: [day(10, smoked: 25), day(10, smoked: 25), day(18)],
      ),
      10,
    );
  });

  test('a zero-target plan is followed by a zero-target plan, even when '
      'its Recovery allowance was smoked', () {
    for (final smoked in [3, 0]) {
      expect(
        taperedTarget(
          baseline: 20,
          fagerstromScore: 7,
          pace: TaperPace.fast,
          previousPlans: [day(0, smoked: smoked)],
        ),
        0,
      );
    }
  });

  test('takes the step of the current Fagerström score from the previous '
      'stored target', () {
    expect(
      taperedTarget(
        baseline: 20,
        fagerstromScore: 1,
        previousPlans: [day(18, smoked: 0), day(18), day(18)],
      ),
      15,
    );
  });

  test('never goes below zero', () {
    expect(taperedTarget(baseline: 2, fagerstromScore: 0), 0);
    expect(
      taperedTarget(
        baseline: 20,
        fagerstromScore: 0,
        pace: TaperPace.fast,
        previousPlans: [day(1, smoked: 0)],
      ),
      0,
    );
  });

  test('takes a step of 1 without a Fagerström score', () {
    expect(taperedTarget(baseline: 10, fagerstromScore: null), 9);
  });

  test('an unknown stored pace reads as normal', () {
    expect(TaperPace.fromName('fast'), TaperPace.fast);
    expect(TaperPace.fromName(null), TaperPace.normal);
    expect(TaperPace.fromName('sprint'), TaperPace.normal);
  });

  group('Goal', () {
    test('a Reduce Goal stops the taper at its N', () {
      expect(
        taperedTarget(
          baseline: 20,
          fagerstromScore: 1,
          pace: TaperPace.fast,
          goal: const Goal.reduceTo(5),
          previousPlans: [day(7)],
        ),
        5,
      );
      expect(
        taperedTarget(
          baseline: 20,
          fagerstromScore: 1,
          pace: TaperPace.fast,
          goal: const Goal.reduceTo(5),
          previousPlans: [day(5)],
        ),
        5,
      );
    });

    test('a Reduce Goal holds the first Daily plan at its N too', () {
      expect(
        taperedTarget(
          baseline: 6,
          fagerstromScore: 1,
          goal: const Goal.reduceTo(5),
        ),
        5,
      );
    });

    test('a Reduce Goal above the current target holds it there', () {
      expect(
        taperedTarget(
          baseline: 20,
          fagerstromScore: 7,
          pace: TaperPace.fast,
          goal: const Goal.reduceTo(8),
          previousPlans: [day(3)],
        ),
        3,
      );
      expect(
        taperedTarget(
          baseline: 4,
          fagerstromScore: 7,
          goal: const Goal.reduceTo(8),
        ),
        4,
      );
    });

    test('Quit tapers to zero', () {
      expect(
        taperedTarget(
          baseline: 20,
          fagerstromScore: 7,
          pace: TaperPace.fast,
          goal: const Goal.quit(),
          previousPlans: [day(1)],
        ),
        0,
      );
    });

    test('is stored as its N, zero for Quit', () {
      expect(Goal.fromCigarettes(0), const Goal.quit());
      expect(Goal.fromCigarettes(null), const Goal.quit());
      expect(Goal.fromCigarettes(6), const Goal.reduceTo(6));
      expect(const Goal.reduceTo(6).cigarettesPerDay, 6);
      expect(const Goal.quit().isQuit, isTrue);
      expect(const Goal.reduceTo(6).isQuit, isFalse);
    });
  });
}

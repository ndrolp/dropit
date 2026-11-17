import 'package:dropit/core/models/daily_plan_taper.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('first Daily plan is Baseline minus the step', () {
    expect(taperedTarget(baseline: 20, fagerstromScore: 7), 19);
  });

  test('steps down from the previous target when the user stayed within '
      'it', () {
    expect(
      taperedTarget(
        baseline: 20,
        fagerstromScore: 4,
        previousPlan: const PreviousDailyPlan(target: 15, smoked: 15),
      ),
      13,
    );
  });

  test('holds the target when the previous plan went over it', () {
    expect(
      taperedTarget(
        baseline: 20,
        fagerstromScore: 4,
        previousPlan: const PreviousDailyPlan(target: 15, smoked: 16),
      ),
      15,
    );
  });

  test('a zero-target plan is followed by a zero-target plan, even when '
      'its Recovery allowance was smoked', () {
    expect(
      taperedTarget(
        baseline: 20,
        fagerstromScore: 7,
        previousPlan: const PreviousDailyPlan(target: 0, smoked: 3),
      ),
      0,
    );
    expect(
      taperedTarget(
        baseline: 20,
        fagerstromScore: 7,
        previousPlan: const PreviousDailyPlan(target: 0, smoked: 0),
      ),
      0,
    );
  });

  test('takes the step of the current Fagerström score from the previous '
      'stored target', () {
    expect(
      taperedTarget(
        baseline: 20,
        fagerstromScore: 1,
        previousPlan: const PreviousDailyPlan(target: 18, smoked: 0),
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
        previousPlan: const PreviousDailyPlan(target: 1, smoked: 0),
      ),
      0,
    );
  });

  test('takes a step of 1 without a Fagerström score', () {
    expect(taperedTarget(baseline: 10, fagerstromScore: null), 9);
  });
}

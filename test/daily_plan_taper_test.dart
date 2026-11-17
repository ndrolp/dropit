import 'package:dropit/core/models/daily_plan_taper.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('first Daily plan is Baseline minus the step', () {
    expect(
      taperedTarget(baseline: 20, fagerstromScore: 7, previousPlans: const []),
      19,
    );
  });

  test('steps down from the previous target when the user stayed within '
      'it', () {
    expect(
      taperedTarget(
        baseline: 20,
        fagerstromScore: 4,
        previousPlans: const [PreviousDailyPlan(target: 15, smoked: 15)],
      ),
      13,
    );
  });

  test('holds the target when the most recent plan went over it', () {
    expect(
      taperedTarget(
        baseline: 20,
        fagerstromScore: 4,
        previousPlans: const [
          PreviousDailyPlan(target: 17, smoked: 17),
          PreviousDailyPlan(target: 15, smoked: 16),
        ],
      ),
      15,
    );
  });

  test('a zero-target plan is followed by zero-target plans, even after a '
      'recovery plan raised its target and was broken', () {
    expect(
      taperedTarget(
        baseline: 20,
        fagerstromScore: 7,
        previousPlans: const [
          PreviousDailyPlan(target: 1, smoked: 1),
          PreviousDailyPlan(target: 3, smoked: 5),
        ],
      ),
      0,
    );
  });

  test('never increases past a lower earlier target', () {
    expect(
      taperedTarget(
        baseline: 20,
        fagerstromScore: 4,
        previousPlans: const [
          PreviousDailyPlan(target: 15, smoked: 10),
          PreviousDailyPlan(target: 16, smoked: 10),
        ],
      ),
      13,
    );
  });

  test('never goes below zero', () {
    expect(
      taperedTarget(baseline: 2, fagerstromScore: 0, previousPlans: const []),
      0,
    );
    expect(
      taperedTarget(
        baseline: 20,
        fagerstromScore: 0,
        previousPlans: const [PreviousDailyPlan(target: 1, smoked: 0)],
      ),
      0,
    );
  });

  test('takes a step of 1 without a Fagerström score', () {
    expect(
      taperedTarget(
        baseline: 10,
        fagerstromScore: null,
        previousPlans: const [],
      ),
      9,
    );
  });
}

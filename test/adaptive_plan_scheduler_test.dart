import 'package:dropit/core/models/adaptive_plan_scheduler.dart';
import 'package:dropit/core/models/planner_advice.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const scheduler = AdaptivePlanScheduler();
  final date = DateTime(2026, 10, 1);

  test('excludes overnight hours and the 30-minute meal buffer', () {
    final schedule = scheduler.createSchedule(
      date: date,
      baselineCigarettes: 12,
      fagerstromScore: 5,
      firstCigaretteMinutes: 0,
      cravings: const [],
      smokingEvents: const [],
      mealTimes: [DateTime(2026, 10, 1, 12)],
    );

    expect(schedule.targetCigarettes, 10);
    expect(
      schedule.slots,
      everyElement(
        predicate<PlannedCigaretteSlot>(
          (slot) =>
              slot.time.hour > 5 ||
              (slot.time.hour == 5 && slot.time.minute >= 30),
        ),
      ),
    );
    expect(
      schedule.slots,
      everyElement(
        predicate<PlannedCigaretteSlot>(
          (slot) =>
              slot.time.difference(DateTime(2026, 10, 1, 12)).abs() >
              const Duration(minutes: 30),
        ),
      ),
    );
    expect(
      schedule.slots.map((slot) => slot.time),
      isNot(contains(DateTime(2026, 10, 1))),
    );
    expect(
      schedule.slots.map((slot) => slot.time),
      isNot(contains(DateTime(2026, 10, 1, 0, 30))),
    );
  });

  test('uses craving and smoking patterns to give actionable advice', () {
    final schedule = scheduler.createSchedule(
      date: date,
      baselineCigarettes: 8,
      fagerstromScore: 8,
      firstCigaretteMinutes: 0,
      cravings: [
        CravingPattern(timestamp: DateTime(2026, 9, 30, 10), intensity: 10),
      ],
      smokingEvents: [DateTime(2026, 9, 29, 10), DateTime(2026, 9, 30, 10)],
      mealTimes: const [],
    );

    final advice = schedule.slots.map((slot) => slot.notes).join('\n');
    expect(advice, contains(PlannerAdvice.highCraving));
    expect(advice, contains(PlannerAdvice.usualSmokingTime));
  });

  test('leaves routine slots without advice', () {
    final schedule = scheduler.createSchedule(
      date: date,
      baselineCigarettes: 4,
      fagerstromScore: 8,
      firstCigaretteMinutes: 0,
      cravings: const [],
      smokingEvents: const [],
      mealTimes: const [],
    );

    expect(
      schedule.slots,
      everyElement(
        predicate<PlannedCigaretteSlot>((slot) => slot.notes.isEmpty),
      ),
    );
  });

  test('explains when an ideal slot is moved for a meal buffer', () {
    final schedule = scheduler.createSchedule(
      date: date,
      baselineCigarettes: 4,
      fagerstromScore: 0,
      firstCigaretteMinutes: 0,
      cravings: const [],
      smokingEvents: const [],
      mealTimes: [DateTime(2026, 10, 1, 14)],
    );

    expect(schedule.slots, hasLength(1));
    expect(schedule.slots.single.notes, contains(PlannerAdvice.mealBuffer));
  });

  test('without a given target, takes one taper step from Baseline '
      'whatever the recent smoking history', () {
    final schedule = scheduler.createSchedule(
      date: date,
      baselineCigarettes: 10,
      fagerstromScore: 4,
      firstCigaretteMinutes: 0,
      cravings: const [],
      smokingEvents: List.generate(
        11,
        (index) => DateTime(2026, 9, 30, 8).add(Duration(minutes: index)),
      ),
      mealTimes: const [],
    );

    expect(schedule.targetCigarettes, 8);
  });

  test('can create a smoke-free plan with no cigarette slots', () {
    final schedule = scheduler.createSchedule(
      date: date,
      baselineCigarettes: 1,
      fagerstromScore: 0,
      firstCigaretteMinutes: 0,
      cravings: const [],
      smokingEvents: const [],
      mealTimes: const [],
    );

    expect(schedule.targetCigarettes, 0);
    expect(schedule.slots, isEmpty);
  });
}

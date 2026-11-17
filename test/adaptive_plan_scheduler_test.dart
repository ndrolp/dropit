import 'package:dropit/core/models/adaptive_plan_scheduler.dart';
import 'package:dropit/core/models/planner_advice.dart';
import 'package:dropit/core/models/smoking_window.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const scheduler = AdaptivePlanScheduler();
  final date = DateTime(2026, 10, 1);
  const wideWindow = SmokingWindow(
    firstMinute: 5 * 60 + 30,
    lastMinute: 23 * 60 + 30,
  );

  test('places Planned cigarettes only inside the Smoking window', () {
    final schedule = scheduler.createSchedule(
      date: date,
      baselineCigarettes: 12,
      fagerstromScore: 5,
      window: const SmokingWindow(firstMinute: 9 * 60, lastMinute: 21 * 60),
      cravings: const [],
      smokingEvents: const [],
      mealTimes: const [],
    );

    expect(schedule.slots, hasLength(10));
    for (final slot in schedule.slots) {
      expect(slot.time.isBefore(DateTime(2026, 10, 1, 9)), isFalse);
      expect(slot.time.isAfter(DateTime(2026, 10, 1, 21)), isFalse);
    }
  });

  test('fits a window shorter than the default', () {
    final schedule = scheduler.createSchedule(
      date: date,
      baselineCigarettes: 4,
      fagerstromScore: 0,
      window: const SmokingWindow(firstMinute: 18 * 60, lastMinute: 19 * 60),
      cravings: const [],
      smokingEvents: const [],
      mealTimes: const [],
    );

    expect(schedule.slots.map((slot) => slot.time), [
      DateTime(2026, 10, 1, 18, 30),
    ]);
  });

  test('regenerating near the end of the window keeps to what is left', () {
    final now = DateTime(2026, 10, 1, 21, 50);
    final schedule = scheduler.createSchedule(
      date: now,
      baselineCigarettes: 6,
      fagerstromScore: 8,
      window: SmokingWindow.defaultWindow.remainingFrom(now),
      cravings: const [],
      smokingEvents: const [],
      mealTimes: const [],
      targetCigarettes: 3,
    );

    expect(schedule.slots.map((slot) => slot.time), [
      DateTime(2026, 10, 1, 22),
      DateTime(2026, 10, 1, 22, 30),
    ]);
  });

  test('excludes overnight hours and the 30-minute meal buffer', () {
    final schedule = scheduler.createSchedule(
      date: date,
      baselineCigarettes: 12,
      fagerstromScore: 5,
      window: wideWindow,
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
      window: wideWindow,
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
      window: wideWindow,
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
      window: wideWindow,
      cravings: const [],
      smokingEvents: const [],
      mealTimes: [DateTime(2026, 10, 1, 14)],
    );

    expect(schedule.slots, hasLength(1));
    expect(schedule.slots.single.notes, contains(PlannerAdvice.mealBuffer));
  });

  test('adjusts the target cautiously using recent smoking history', () {
    final schedule = scheduler.createSchedule(
      date: date,
      baselineCigarettes: 10,
      fagerstromScore: 4,
      window: wideWindow,
      cravings: const [],
      smokingEvents: List.generate(
        11,
        (index) => DateTime(2026, 9, 30, 8).add(Duration(minutes: index)),
      ),
      mealTimes: const [],
    );

    expect(schedule.targetCigarettes, 9);
  });

  test('can create a smoke-free plan with no cigarette slots', () {
    final schedule = scheduler.createSchedule(
      date: date,
      baselineCigarettes: 1,
      fagerstromScore: 0,
      window: wideWindow,
      cravings: const [],
      smokingEvents: const [],
      mealTimes: const [],
    );

    expect(schedule.targetCigarettes, 0);
    expect(schedule.slots, isEmpty);
  });
}

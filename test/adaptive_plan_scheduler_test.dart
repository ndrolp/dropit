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

  test('keeps the target when fewer Planned cigarettes fit the Smoking '
      'window, placing all that fit', () {
    final schedule = scheduler.createSchedule(
      date: date,
      baselineCigarettes: 20,
      fagerstromScore: 5,
      window: const SmokingWindow(firstMinute: 18 * 60, lastMinute: 21 * 60),
      cravings: const [],
      smokingEvents: const [],
      mealTimes: [DateTime(2026, 10, 1, 19, 30)],
      targetCigarettes: 10,
    );

    expect(schedule.targetCigarettes, 10);
    expect(schedule.slots.map((slot) => slot.time), [
      DateTime(2026, 10, 1, 18),
      DateTime(2026, 10, 1, 18, 30),
      DateTime(2026, 10, 1, 20, 30),
      DateTime(2026, 10, 1, 21),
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

  test('without a given target, takes one taper step from Baseline '
      'whatever the recent smoking history', () {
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

    expect(schedule.targetCigarettes, 8);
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

  group('placement', () {
    DateTime placeOne({required int daysAgoFrom, required int daysAgoTo}) {
      final schedule = scheduler.createSchedule(
        date: date,
        baselineCigarettes: 20,
        fagerstromScore: 8,
        window: wideWindow,
        cravings: [
          for (var day = daysAgoFrom; day <= daysAgoTo; day++)
            CravingPattern(
              timestamp: DateTime(2026, 10, 1, 8).subtract(Duration(days: day)),
              intensity: 5,
            ),
        ],
        smokingEvents: [
          for (var day = daysAgoFrom; day <= daysAgoTo; day++)
            DateTime(2026, 10, 1, 8).subtract(Duration(days: day)),
        ],
        mealTimes: const [],
        targetCigarettes: 1,
      );
      return schedule.slots.single.time;
    }

    test('pulls a Planned cigarette toward recent cravings and smoking', () {
      final time = placeOne(daysAgoFrom: 1, daysAgoTo: 7);

      expect(
        time.difference(DateTime(2026, 10, 1, 8)).abs(),
        lessThanOrEqualTo(const Duration(minutes: 45)),
      );
    });

    test('ignores cravings and smoking older than 14 days', () {
      expect(
        placeOne(daysAgoFrom: 15, daysAgoTo: 30),
        DateTime(2026, 10, 1, 14, 30),
      );
    });
  });

  group('Advice', () {
    // With one Planned cigarette and no history, the slot sits mid-day
    // at 14:30, so each rule can be exercised against that time.
    final slotTime = DateTime(2026, 10, 1, 14, 30);

    PlannedCigaretteSlot singleSlot({
      List<CravingPattern> cravings = const [],
      List<DateTime> smokingEvents = const [],
      List<DateTime> mealTimes = const [],
    }) {
      final schedule = scheduler.createSchedule(
        date: date,
        baselineCigarettes: 20,
        fagerstromScore: 8,
        window: wideWindow,
        cravings: cravings,
        smokingEvents: smokingEvents,
        mealTimes: mealTimes,
        targetCigarettes: 1,
      );
      expect(schedule.slots.single.time, slotTime);
      return schedule.slots.single;
    }

    test('after a meal is given 60 minutes after lunch', () {
      final slot = singleSlot(mealTimes: [DateTime(2026, 10, 1, 13, 30)]);

      expect(slot.notes, PlannerAdvice.afterMeal);
    });

    test('after a meal is not given 120 minutes after lunch', () {
      final slot = singleSlot(mealTimes: [DateTime(2026, 10, 1, 12, 30)]);

      expect(slot.notes, isEmpty);
    });

    test('high craving needs two strong cravings near this time', () {
      final slot = singleSlot(
        cravings: [
          CravingPattern(timestamp: DateTime(2026, 9, 28, 14), intensity: 7),
          CravingPattern(timestamp: DateTime(2026, 9, 30, 15), intensity: 9),
        ],
      );

      expect(slot.notes, PlannerAdvice.highCraving);
    });

    test('a single strong craving is not high craving', () {
      final slot = singleSlot(
        cravings: [
          CravingPattern(
            timestamp: DateTime(2026, 9, 30, 14, 30),
            intensity: 10,
          ),
        ],
      );

      expect(slot.notes, isEmpty);
    });

    test('mild cravings are not high craving', () {
      final slot = singleSlot(
        cravings: [
          CravingPattern(
            timestamp: DateTime(2026, 9, 29, 14, 30),
            intensity: 6,
          ),
          CravingPattern(
            timestamp: DateTime(2026, 9, 30, 14, 30),
            intensity: 6,
          ),
        ],
      );

      expect(slot.notes, isEmpty);
    });

    test('cravings older than 14 days are not high craving', () {
      final slot = singleSlot(
        cravings: [
          CravingPattern(
            timestamp: DateTime(2026, 9, 16, 14, 30),
            intensity: 9,
          ),
          CravingPattern(
            timestamp: DateTime(2026, 9, 30, 14, 30),
            intensity: 9,
          ),
        ],
      );

      expect(slot.notes, isEmpty);
    });

    List<DateTime> smokedAt1430OnDays(int days) => [
      for (var day = 1; day <= days; day++)
        DateTime(2026, 10, 1, 14, 30).subtract(Duration(days: day)),
    ];

    test('usual smoking time needs smoking on half of the last 14 days', () {
      final slot = singleSlot(smokingEvents: smokedAt1430OnDays(7));

      expect(slot.notes, PlannerAdvice.usualSmokingTime);
    });

    test('smoking on fewer than half of the days is not usual', () {
      final slot = singleSlot(smokingEvents: smokedAt1430OnDays(6));

      expect(slot.notes, isEmpty);
    });

    test('a single heavy day is not a usual smoking time', () {
      final slot = singleSlot(
        smokingEvents: [
          for (var minute = 0; minute < 10; minute++)
            DateTime(2026, 9, 30, 14, minute * 5),
        ],
      );

      expect(slot.notes, isEmpty);
    });

    test('smoking older than 14 days does not make a usual time', () {
      final slot = singleSlot(
        smokingEvents: [
          for (var day = 10; day <= 20; day++)
            DateTime(2026, 10, 1, 14, 30).subtract(Duration(days: day)),
        ],
      );

      expect(slot.notes, isEmpty);
    });

    test('high craving wins over after a meal and usual smoking time', () {
      final slot = singleSlot(
        cravings: [
          CravingPattern(
            timestamp: DateTime(2026, 9, 29, 14, 30),
            intensity: 8,
          ),
          CravingPattern(
            timestamp: DateTime(2026, 9, 30, 14, 30),
            intensity: 8,
          ),
        ],
        smokingEvents: smokedAt1430OnDays(14),
        mealTimes: [DateTime(2026, 10, 1, 13, 30)],
      );

      expect(slot.notes, PlannerAdvice.highCraving);
    });

    test('after a meal wins over usual smoking time', () {
      final slot = singleSlot(
        smokingEvents: smokedAt1430OnDays(14),
        mealTimes: [DateTime(2026, 10, 1, 13, 30)],
      );

      expect(slot.notes, PlannerAdvice.afterMeal);
    });
  });
}

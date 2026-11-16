import 'package:dropit/features/statistic/records_analytics.dart';
import 'package:dropit/features/statistic/weekly_review.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final today = DateTime(2026, 10, 7);

  /// Seven days ending today; [day] builds the record for offset 0..6.
  WeeklyReview review(
    DailySmokingRecord Function(DateTime date, int offset) day, {
    int baseline = 10,
  }) => buildWeeklyReview(
    analytics: RecordsAnalytics(
      records: [
        for (var offset = 0; offset < 7; offset++)
          day(today.subtract(Duration(days: 6 - offset)), offset),
      ],
      topUnplannedTrigger: null,
    ),
    baselineCigarettesPerDay: baseline,
    smokingEvents: const [],
    achievements: const [],
  );

  DailySmokingRecord untracked(DateTime date) => DailySmokingRecord(
    date: date,
    planned: 0,
    plannedSmoked: 0,
    unplannedSmoked: 0,
    missed: 0,
    pendingConfirmation: 0,
  );

  DailySmokingRecord tracked(
    DateTime date, {
    int smoked = 0,
    int unplanned = 0,
    int scheduled = 0,
    int pending = 0,
  }) => DailySmokingRecord(
    date: date,
    hasPlan: true,
    planned: 4,
    plannedSmoked: smoked,
    unplannedSmoked: unplanned,
    missed: 4 - smoked - scheduled - pending,
    pendingConfirmation: pending,
    scheduled: scheduled,
  );

  test('days without a Daily plan are neither smoke-free nor reduction', () {
    final result = review((date, _) => untracked(date));

    expect(result.smokeFreeStreak, 0);
    expect(result.reduction, 0);
  });

  test('today in progress neither extends nor breaks the streak', () {
    final result = review(
      (date, offset) => offset == 6
          ? tracked(date, scheduled: 4)
          : offset >= 3
          ? tracked(date)
          : untracked(date),
    );

    expect(result.smokeFreeStreak, 3);
  });

  test('a smoke today breaks the streak even before the day is resolved', () {
    final result = review(
      (date, offset) => offset == 6
          ? tracked(date, unplanned: 1, scheduled: 3)
          : tracked(date),
    );

    expect(result.smokeFreeStreak, 0);
  });

  test('a day with a Pending confirmation or a smoke breaks the streak', () {
    expect(
      review(
        (date, offset) =>
            offset == 4 ? tracked(date, pending: 1) : tracked(date),
      ).smokeFreeStreak,
      2,
    );
    expect(
      review(
        (date, offset) =>
            offset == 5 ? tracked(date, smoked: 1) : tracked(date),
      ).smokeFreeStreak,
      1,
    );
  });

  test('reduction counts finished tracked days, at least zero per day', () {
    final result = review(
      (date, offset) => switch (offset) {
        0 || 1 => untracked(date),
        2 => tracked(date, smoked: 4, unplanned: 8), // 12 > baseline → 0
        6 => tracked(date, scheduled: 4), // today: not finished
        _ => tracked(date, smoked: 2), // 10 - 2 = 8 each, three days
      },
    );

    expect(result.reduction, 24);
  });
}

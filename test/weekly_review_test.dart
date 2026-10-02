import 'package:dropit/features/statistic/records_analytics.dart';
import 'package:dropit/features/statistic/weekly_review.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('weekly review excludes planned audit events from smoking patterns', () {
    final now = DateTime(2026, 10, 2);
    final records = List.generate(
      7,
      (index) => DailySmokingRecord(
        date: now.subtract(Duration(days: 6 - index)),
        planned: 0,
        plannedSmoked: 0,
        unplannedSmoked: index == 3 ? 1 : 0,
        missed: 0,
        pendingConfirmation: 0,
      ),
    );
    final review = buildWeeklyReview(
      analytics: RecordsAnalytics(
        records: records,
        topUnplannedTrigger: 'Stress',
      ),
      baselineCigarettesPerDay: 2,
      smokingEvents: const [],
      achievements: const [],
    );

    expect(review.reduction, 13);
    expect(review.smokeFreeStreak, 3);
    expect(review.recommendation, WeeklyRecommendation.celebrate);
  });
}

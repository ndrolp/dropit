import 'package:dropit/features/dashboard/dashboard_metrics.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('calculates confirmed net savings, time, money, and plan progress', () {
    const metrics = DashboardMetrics(
      planned: 10,
      smoked: 3,
      missed: 5,
      unplanned: 2,
      pricePerCigarette: 0.5,
    );

    expect(metrics.handled, 8);
    expect(metrics.remaining, 2);
    expect(metrics.netSkipped, 3);
    expect(metrics.timeSavedMinutes, 15);
    expect(metrics.moneySaved, 1.5);
    expect(metrics.progressPercent, 80);
  });

  test(
    'does not report negative savings when unplanned smoking exceeds skips',
    () {
      const metrics = DashboardMetrics(
        planned: 4,
        smoked: 2,
        missed: 1,
        unplanned: 3,
        pricePerCigarette: 0.4,
      );

      expect(metrics.netSkipped, 0);
      expect(metrics.timeSavedMinutes, 0);
      expect(metrics.moneySaved, 0);
    },
  );

  test('uses historical outcomes for cumulative savings', () {
    const metrics = DashboardMetrics(
      planned: 4,
      smoked: 1,
      missed: 1,
      unplanned: 0,
      pricePerCigarette: 0.5,
      cumulativeMissed: 8,
      cumulativeUnplanned: 3,
    );

    expect(metrics.netSkipped, 5);
    expect(metrics.timeSavedMinutes, 25);
    expect(metrics.moneySaved, 2.5);
  });
}

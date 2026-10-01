import 'dart:math' as math;

class DashboardMetrics {
  const DashboardMetrics({
    required this.planned,
    required this.smoked,
    required this.missed,
    required this.unplanned,
    required this.pricePerCigarette,
    this.cumulativeMissed,
    this.cumulativeUnplanned,
  });

  static const minutesPerCigarette = 5;

  final int planned;
  final int smoked;
  final int missed;
  final int unplanned;
  final double pricePerCigarette;
  final int? cumulativeMissed;
  final int? cumulativeUnplanned;

  int get handled => smoked + missed;
  int get remaining => math.max(0, planned - handled);
  int get netSkipped => math.max(
    0,
    (cumulativeMissed ?? missed) - (cumulativeUnplanned ?? unplanned),
  );
  int get timeSavedMinutes => netSkipped * minutesPerCigarette;
  double get moneySaved => netSkipped * pricePerCigarette;
  int get progressPercent =>
      planned == 0 ? 0 : (handled / planned * 100).round();
  double get progress => planned == 0 ? 0 : handled / planned;
}

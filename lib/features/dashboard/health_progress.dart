enum HealthMilestoneId { firstDay, firstWeeks, firstYear }

class HealthProgress {
  const HealthProgress({
    required this.smokeFreeSince,
    required this.daysSmokeFree,
    required this.completedMilestones,
    required this.nextMilestone,
  });

  final DateTime? smokeFreeSince;
  final int? daysSmokeFree;
  final List<HealthMilestoneId> completedMilestones;
  final HealthMilestoneId? nextMilestone;
}

HealthProgress buildHealthProgress({
  required DateTime now,
  required DateTime? targetDate,
  required Iterable<DateTime> smokeFreePlanDates,
}) {
  final today = DateTime(now.year, now.month, now.day);
  final eligibleTarget = targetDate == null
      ? null
      : DateTime(targetDate.year, targetDate.month, targetDate.day);
  final zeroTargetStart = smokeFreePlanDates
      .map((date) => DateTime(date.year, date.month, date.day))
      .where((date) => !date.isAfter(today))
      .fold<DateTime?>(null, (first, date) {
        if (first == null || date.isBefore(first)) return date;
        return first;
      });
  final start = eligibleTarget != null && !eligibleTarget.isAfter(today)
      ? eligibleTarget
      : zeroTargetStart;
  if (start == null) {
    return const HealthProgress(
      smokeFreeSince: null,
      daysSmokeFree: null,
      completedMilestones: [],
      nextMilestone: null,
    );
  }
  final days = today.difference(start).inDays + 1;
  final completed = <HealthMilestoneId>[
    if (days >= 1) HealthMilestoneId.firstDay,
    if (days >= 14) HealthMilestoneId.firstWeeks,
    if (days >= 365) HealthMilestoneId.firstYear,
  ];
  final next = days < 1
      ? HealthMilestoneId.firstDay
      : days < 14
      ? HealthMilestoneId.firstWeeks
      : days < 365
      ? HealthMilestoneId.firstYear
      : null;
  return HealthProgress(
    smokeFreeSince: start,
    daysSmokeFree: days,
    completedMilestones: completed,
    nextMilestone: next,
  );
}

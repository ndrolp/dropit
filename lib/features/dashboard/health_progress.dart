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

/// Health milestones measured from Smoke-free since, in full 24-hour
/// periods without smoking.
HealthProgress buildHealthProgress({
  required DateTime now,
  required DateTime? smokeFreeSince,
}) {
  final start = smokeFreeSince;
  if (start == null || start.isAfter(now)) {
    return const HealthProgress(
      smokeFreeSince: null,
      daysSmokeFree: null,
      completedMilestones: [],
      nextMilestone: null,
    );
  }
  final days = now.difference(start).inHours ~/ 24;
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

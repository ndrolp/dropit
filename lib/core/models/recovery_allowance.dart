import 'package:dropit/core/models/smoking_window.dart';

/// Whether a Daily plan's Planned cigarettes are a Recovery allowance (see
/// GLOSSARY.md): Planned cigarettes on a zero-target Daily plan.
bool isRecoveryAllowance({required int target, required int planned}) =>
    target == 0 && planned > 0;

/// The times of a Recovery allowance after a lapse at [now]: up to three,
/// fewer for a small Baseline or little time left. Existing Planned
/// cigarettes are deliberately not considered or changed by this rule.
/// They lie inside the Smoking window: from now or the first cigarette
/// time, whichever is later, to the last cigarette time.
List<DateTime> recoveryAllowanceTimes({
  required DateTime now,
  required int baselineCigarettesPerDay,
  required SmokingWindow window,
}) {
  final dayStart = window.startOn(now);
  final start = now.isAfter(dayStart) ? now : dayStart;
  final dayEnd = window.endOn(now);
  if (!start.isBefore(dayEnd)) return const [];

  final availableHours = dayEnd.difference(start).inMinutes / 60;
  final requested = baselineCigarettesPerDay <= 0
      ? 1
      : baselineCigarettesPerDay.clamp(1, 3);
  final count = requested.clamp(1, availableHours.ceil());
  final intervalMinutes = (availableHours * 60 / (count + 1)).floor();

  return List.generate(count, (index) {
    final candidate = start
        .add(Duration(minutes: intervalMinutes * (index + 1)))
        .copyWith(second: 0, millisecond: 0, microsecond: 0);
    return candidate.isAfter(dayEnd) ? dayEnd : candidate;
  });
}

import 'package:dropit/core/models/smoking_window.dart';

class RecoverySlot {
  const RecoverySlot(this.time);

  final DateTime time;
}

/// Builds a short, forward-looking plan after a smoke-free lapse.
/// Existing rows are deliberately not considered or changed by this rule.
/// The day ends at the Smoking window's last cigarette time.
List<RecoverySlot> buildSmokeFreeRecoverySlots({
  required DateTime now,
  required int baselineCigarettesPerDay,
  required SmokingWindow window,
}) {
  final dayEnd = window.endOn(now);
  if (!now.isBefore(dayEnd)) return const [];

  final availableHours = dayEnd.difference(now).inMinutes / 60;
  final requested = baselineCigarettesPerDay <= 0
      ? 1
      : baselineCigarettesPerDay.clamp(1, 3);
  final count = requested.clamp(1, availableHours.ceil());
  final intervalMinutes = (availableHours * 60 / (count + 1)).floor();

  return List.generate(count, (index) {
    final candidate = now
        .add(Duration(minutes: intervalMinutes * (index + 1)))
        .copyWith(second: 0, millisecond: 0, microsecond: 0);
    return RecoverySlot(candidate.isAfter(dayEnd) ? dayEnd : candidate);
  });
}

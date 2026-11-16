import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';

PlannedCigaretteData? nearestPendingCigarette(
  List<PlannedCigaretteData> cigarettes,
  DateTime selectedTime,
) {
  final pending = cigarettes
      .where((cigarette) => cigarette.status == CigaretteStatus.scheduled)
      .toList();
  if (pending.isEmpty) {
    return null;
  }

  return pending.reduce(
    (nearest, candidate) =>
        candidate.plannedTime.difference(selectedTime).abs() <
            nearest.plannedTime.difference(selectedTime).abs()
        ? candidate
        : nearest,
  );
}

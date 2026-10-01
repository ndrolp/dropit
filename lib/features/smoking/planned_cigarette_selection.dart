import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/planed_cigarrete.dart';

PlanedCigarreteData? nearestPendingCigarette(
  List<PlanedCigarreteData> cigarettes,
  DateTime selectedTime,
) {
  final pending = cigarettes
      .where((cigarette) => cigarette.status == CigarreteStatus.planed)
      .toList();
  if (pending.isEmpty) {
    return null;
  }

  return pending.reduce(
    (nearest, candidate) =>
        candidate.planedTime.difference(selectedTime).abs() <
            nearest.planedTime.difference(selectedTime).abs()
        ? candidate
        : nearest,
  );
}

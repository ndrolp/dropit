import 'package:drift/drift.dart';

import "../tables/planned_cigarette.dart";
import "../database.dart";

part "planned_cigarette_dao.g.dart";

@DriftAccessor(tables: [PlannedCigarette])
class PlannedCigaretteDao extends DatabaseAccessor<AppDatabase>
    with _$PlannedCigaretteDaoMixin {
  PlannedCigaretteDao(AppDatabase db) : super(db);

  Future<List<PlannedCigaretteData>> getAllPlannedCigarettes() async {
    return await select(plannedCigarette).get();
  }

  Future<int> insertPlannedCigarette(PlannedCigaretteCompanion companion) =>
      into(plannedCigarette).insert(companion);

  Future<void> updatePlannedCigarette(PlannedCigaretteData data) async {
    await update(plannedCigarette).replace(data);
  }

  Future<void> markPreviousDaysPlannedCigarettesForConfirmation(
    DateTime now,
  ) async {
    final todayStart = DateTime(now.year, now.month, now.day);
    final previousDaysCigarettes =
        await (select(plannedCigarette)..where(
              (cigarette) =>
                  cigarette.plannedTime.isSmallerThanValue(todayStart),
            ))
            .get();

    for (final cigarette in previousDaysCigarettes) {
      if (cigarette.status == CigaretteStatus.scheduled) {
        await updatePlannedCigarette(
          cigarette.copyWith(status: CigaretteStatus.pendingConfirmation),
        );
      }
    }
  }

  Future<List<PlannedCigaretteData>> getPendingConfirmations() async {
    final cigarettes = await getAllPlannedCigarettes();
    return cigarettes
        .where(
          (cigarette) =>
              cigarette.status == CigaretteStatus.pendingConfirmation,
        )
        .toList()
      ..sort(
        (first, second) => second.plannedTime.compareTo(first.plannedTime),
      );
  }

  Future<void> deletePlannedCigarette(int id) async {
    await (delete(plannedCigarette)..where((tbl) => tbl.id.equals(id))).go();
  }

  Future<PlannedCigaretteData?> getById(int id) {
    return (select(
      plannedCigarette,
    )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
  }

  Future<List<PlannedCigaretteData>> getForPlanId(int planId) async {
    return await (select(plannedCigarette)
          ..where((tbl) => tbl.planId.equals(planId))
          ..orderBy([
            (u) =>
                OrderingTerm(expression: u.plannedTime, mode: OrderingMode.asc),
          ]))
        .get();
  }

  Future<List<PlannedCigaretteData>> getForPlanIdAndDate(
    int planId,
    DateTime date,
  ) async {
    return await (select(plannedCigarette)
          ..where((tbl) => tbl.planId.equals(planId))
          ..where(
            (tbl) => tbl.plannedTime.isBetweenValues(
              DateTime(date.year, date.month, date.day),
              DateTime(date.year, date.month, date.day, 23, 59, 59),
            ),
          ))
        .get();
  }

  Future<List<PlannedCigaretteData>> getForToday(int planId) async {
    final now = DateTime.now();
    return await getForPlanIdAndDate(planId, now);
  }

  Future<PlannedCigaretteData?> getNearestHourHighOrLow(int planId) async {
    final now = DateTime.now();
    final todayCigarettes = await getForPlanIdAndDate(planId, now);

    if (todayCigarettes.isEmpty) {
      return null;
    }

    todayCigarettes.sort(
      (a, b) => a.plannedTime
          .difference(now)
          .abs()
          .compareTo(b.plannedTime.difference(now).abs()),
    );

    return todayCigarettes.first;
  }
}

import 'package:drift/drift.dart';

import "../tables/planed_cigarrete.dart";
import "../database.dart";

part "planed_cigarrete_dao.g.dart";

@DriftAccessor(tables: [PlanedCigarrete])
class PlanedCigarreteDao extends DatabaseAccessor<AppDatabase>
    with _$PlanedCigarreteDaoMixin {
  PlanedCigarreteDao(AppDatabase db) : super(db);

  Future<List<PlanedCigarreteData>> getAllPlanedCigarretes() async {
    return await select(planedCigarrete).get();
  }

  Future<void> insertPlanedCigarrete(
    PlanedCigarreteCompanion planedCigarreteCompanion,
  ) async {
    await into(planedCigarrete).insert(planedCigarreteCompanion);
  }

  Future<void> updatePlanedCigarrete(
    PlanedCigarreteData planedCigarreteData,
  ) async {
    await update(planedCigarrete).replace(planedCigarreteData);
  }

  Future<void> markPreviousDaysPlannedCigarettesForConfirmation(
    DateTime now,
  ) async {
    final todayStart = DateTime(now.year, now.month, now.day);
    final previousDaysCigarettes =
        await (select(planedCigarrete)..where(
              (cigarette) =>
                  cigarette.planedTime.isSmallerThanValue(todayStart),
            ))
            .get();

    for (final cigarette in previousDaysCigarettes) {
      if (cigarette.status == CigarreteStatus.planed) {
        await updatePlanedCigarrete(
          cigarette.copyWith(status: CigarreteStatus.pendingConfirmation),
        );
      }
    }
  }

  Future<List<PlanedCigarreteData>> getPendingConfirmations() async {
    final cigarettes = await getAllPlanedCigarretes();
    return cigarettes
        .where(
          (cigarette) =>
              cigarette.status == CigarreteStatus.pendingConfirmation,
        )
        .toList()
      ..sort((first, second) => second.planedTime.compareTo(first.planedTime));
  }

  Future<void> deletePlanedCigarrete(int id) async {
    await (delete(planedCigarrete)..where((tbl) => tbl.id.equals(id))).go();
  }

  Future<PlanedCigarreteData?> getById(int id) {
    return (select(
      planedCigarrete,
    )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
  }

  Future<List<PlanedCigarreteData>> getForPlanId(int planId) async {
    return await (select(planedCigarrete)
          ..where((tbl) => tbl.planId.equals(planId))
          ..orderBy([
            (u) =>
                OrderingTerm(expression: u.planedTime, mode: OrderingMode.asc),
          ]))
        .get();
  }

  Future<List<PlanedCigarreteData>> getForPlanIdAndDate(
    int planId,
    DateTime date,
  ) async {
    return await (select(planedCigarrete)
          ..where((tbl) => tbl.planId.equals(planId))
          ..where(
            (tbl) => tbl.planedTime.isBetweenValues(
              DateTime(date.year, date.month, date.day),
              DateTime(date.year, date.month, date.day, 23, 59, 59),
            ),
          ))
        .get();
  }

  Future<List<PlanedCigarreteData>> getForToday(int planId) async {
    final now = DateTime.now();
    return await getForPlanIdAndDate(planId, now);
  }

  Future<PlanedCigarreteData?> getNearestHourHighOrLow(int planId) async {
    final now = DateTime.now();
    final todayCigarettes = await getForPlanIdAndDate(planId, now);

    if (todayCigarettes.isEmpty) {
      return null;
    }

    todayCigarettes.sort(
      (a, b) => a.planedTime
          .difference(now)
          .abs()
          .compareTo(b.planedTime.difference(now).abs()),
    );

    return todayCigarettes.first;
  }
}

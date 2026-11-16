import 'package:drift/drift.dart' as drift;
import 'package:drift/native.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/daily_plan.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'marks pending cigarettes from previous days for confirmation',
    () async {
      final database = AppDatabase(NativeDatabase.memory());
      addTearDown(database.close);
      final now = DateTime(2026, 10, 1, 12);
      final planId = await database.dailyPlanDao.insertDailyPlan(
        DailyPlanCompanion(
          date: drift.Value(now),
          status: const drift.Value(Status.inProgress),
          targetCigarettes: const drift.Value(4),
        ),
      );
      await database.plannedCigaretteDao.insertPlannedCigarette(
        PlannedCigaretteCompanion(
          planId: drift.Value(planId),
          plannedTime: drift.Value(now.subtract(const Duration(days: 1))),
          status: const drift.Value(CigaretteStatus.scheduled),
        ),
      );
      await database.plannedCigaretteDao.insertPlannedCigarette(
        PlannedCigaretteCompanion(
          planId: drift.Value(planId),
          plannedTime: drift.Value(now.subtract(const Duration(hours: 1))),
          status: const drift.Value(CigaretteStatus.scheduled),
        ),
      );
      await database.plannedCigaretteDao.insertPlannedCigarette(
        PlannedCigaretteCompanion(
          planId: drift.Value(planId),
          plannedTime: drift.Value(now.subtract(const Duration(minutes: 15))),
          status: const drift.Value(CigaretteStatus.smoked),
        ),
      );
      await database.plannedCigaretteDao.insertPlannedCigarette(
        PlannedCigaretteCompanion(
          planId: drift.Value(planId),
          plannedTime: drift.Value(now.add(const Duration(minutes: 30))),
          status: const drift.Value(CigaretteStatus.scheduled),
        ),
      );

      await database.plannedCigaretteDao
          .markPreviousDaysPlannedCigarettesForConfirmation(now);

      final cigarettes = await database.plannedCigaretteDao.getForPlanId(
        planId,
      );
      expect(cigarettes[0].status, CigaretteStatus.pendingConfirmation);
      expect(cigarettes[1].status, CigaretteStatus.scheduled);
      expect(cigarettes[2].status, CigaretteStatus.smoked);
      expect(cigarettes[3].status, CigaretteStatus.scheduled);
      expect(
        await database.plannedCigaretteDao.getPendingConfirmations(),
        hasLength(1),
      );

      await database.plannedCigaretteDao.updatePlannedCigarette(
        cigarettes[0].copyWith(status: CigaretteStatus.skipped),
      );
      expect(
        await database.plannedCigaretteDao.getPendingConfirmations(),
        isEmpty,
      );
    },
  );
}

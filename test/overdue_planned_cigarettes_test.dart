import 'package:drift/drift.dart' as drift;
import 'package:drift/native.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/daily_plan.dart';
import 'package:dropit/database/tables/planed_cigarrete.dart';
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
      await database.planedCigarreteDao.insertPlanedCigarrete(
        PlanedCigarreteCompanion(
          planId: drift.Value(planId),
          planedTime: drift.Value(now.subtract(const Duration(days: 1))),
          status: const drift.Value(CigarreteStatus.planed),
        ),
      );
      await database.planedCigarreteDao.insertPlanedCigarrete(
        PlanedCigarreteCompanion(
          planId: drift.Value(planId),
          planedTime: drift.Value(now.subtract(const Duration(hours: 1))),
          status: const drift.Value(CigarreteStatus.planed),
        ),
      );
      await database.planedCigarreteDao.insertPlanedCigarrete(
        PlanedCigarreteCompanion(
          planId: drift.Value(planId),
          planedTime: drift.Value(now.subtract(const Duration(minutes: 15))),
          status: const drift.Value(CigarreteStatus.smoked),
        ),
      );
      await database.planedCigarreteDao.insertPlanedCigarrete(
        PlanedCigarreteCompanion(
          planId: drift.Value(planId),
          planedTime: drift.Value(now.add(const Duration(minutes: 30))),
          status: const drift.Value(CigarreteStatus.planed),
        ),
      );

      await database.planedCigarreteDao
          .markPreviousDaysPlannedCigarettesForConfirmation(now);

      final cigarettes = await database.planedCigarreteDao.getForPlanId(planId);
      expect(cigarettes[0].status, CigarreteStatus.pendingConfirmation);
      expect(cigarettes[1].status, CigarreteStatus.planed);
      expect(cigarettes[2].status, CigarreteStatus.smoked);
      expect(cigarettes[3].status, CigarreteStatus.planed);
      expect(
        await database.planedCigarreteDao.getPendingConfirmations(),
        hasLength(1),
      );

      await database.planedCigarreteDao.updatePlanedCigarrete(
        cigarettes[0].copyWith(status: CigarreteStatus.missed),
      );
      expect(
        await database.planedCigarreteDao.getPendingConfirmations(),
        isEmpty,
      );
    },
  );

  test('persists a postponed time and optional reason', () async {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    final planId = await database.dailyPlanDao.insertDailyPlan(
      DailyPlanCompanion(
        date: drift.Value(DateTime(2026, 10, 2)),
        status: const drift.Value(Status.inProgress),
        targetCigarettes: const drift.Value(1),
      ),
    );
    await database.planedCigarreteDao.insertPlanedCigarrete(
      PlanedCigarreteCompanion(
        planId: drift.Value(planId),
        planedTime: drift.Value(DateTime(2026, 10, 2, 10)),
        status: const drift.Value(CigarreteStatus.planed),
      ),
    );

    final cigarette = (await database.planedCigarreteDao.getForPlanId(planId))
        .single;
    await database.planedCigarreteDao.updatePlanedCigarrete(
      cigarette.copyWith(
        planedTime: DateTime(2026, 10, 2, 10, 30),
        actionReason: const drift.Value('busy'),
      ),
    );

    final updated = (await database.planedCigarreteDao.getForPlanId(planId))
        .single;
    expect(updated.planedTime, DateTime(2026, 10, 2, 10, 30));
    expect(updated.actionReason, 'busy');
    expect(updated.status, CigarreteStatus.planed);
  });
}

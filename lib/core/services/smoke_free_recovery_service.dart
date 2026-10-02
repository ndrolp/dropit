import 'package:drift/drift.dart' as drift;
import 'package:dropit/core/models/smoke_free_recovery.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/planed_cigarrete.dart';

class SmokeFreeRecoveryService {
  const SmokeFreeRecoveryService(this.database);

  final AppDatabase database;

  Future<bool> isTodaySmokeFreePlan() async {
    final plan = await database.dailyPlanDao.getTodayPlan();
    return plan?.targetCigarettes == 0;
  }

  /// Converts only today's empty smoke-free plan into a short recovery plan.
  /// It never modifies resolved rows or plans from another day.
  Future<int> createTemporaryPlan({DateTime? now}) async {
    final currentTime = now ?? DateTime.now();
    final plan = await database.dailyPlanDao.getTodayPlan();
    if (plan == null || plan.targetCigarettes != 0) return 0;

    final existing = await database.planedCigarreteDao.getForPlanId(plan.id);
    if (existing.isNotEmpty) return 0;
    final profile = await database.userProfileDao.getLastUserProfile();
    final slots = buildSmokeFreeRecoverySlots(
      now: currentTime,
      baselineCigarettesPerDay: profile?.cigarettesPerDay ?? 1,
    );
    if (slots.isEmpty) return 0;

    await database.transaction(() async {
      final latestPlan = await database.dailyPlanDao.getTodayPlan();
      if (latestPlan == null ||
          latestPlan.id != plan.id ||
          latestPlan.targetCigarettes != 0) {
        return;
      }
      final latestRows = await database.planedCigarreteDao.getForPlanId(
        plan.id,
      );
      if (latestRows.isNotEmpty) return;
      await database.dailyPlanDao.updateDailyPlan(
        plan.copyWith(targetCigarettes: slots.length),
      );
      for (final slot in slots) {
        await database.planedCigarreteDao.insertPlanedCigarrete(
          PlanedCigarreteCompanion(
            planId: drift.Value(plan.id),
            planedTime: drift.Value(slot.time),
            status: drift.Value(CigarreteStatus.planed),
          ),
        );
      }
    });
    return slots.length;
  }
}

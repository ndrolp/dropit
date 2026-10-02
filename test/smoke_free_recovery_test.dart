import 'package:drift/drift.dart' as drift;
import 'package:drift/native.dart';
import 'package:dropit/core/models/smoke_free_recovery.dart';
import 'package:dropit/core/services/smoke_free_recovery_service.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/daily_plan.dart';
import 'package:dropit/database/tables/planed_cigarrete.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('recovery slots are future-only and limited to the same day', () {
    final now = DateTime(2026, 10, 2, 10);
    final slots = buildSmokeFreeRecoverySlots(
      now: now,
      baselineCigarettesPerDay: 12,
    );

    expect(slots, hasLength(3));
    expect(slots.every((slot) => slot.time.isAfter(now)), isTrue);
    expect(slots.every((slot) => slot.time.day == now.day), isTrue);
  });

  test('does not create a recovery slot after the recovery cutoff', () {
    expect(
      buildSmokeFreeRecoverySlots(
        now: DateTime(2026, 10, 2, 22, 30),
        baselineCigarettesPerDay: 5,
      ),
      isEmpty,
    );
  });

  test(
    'temporary recovery changes only an empty zero-target plan for today',
    () async {
      final database = AppDatabase(NativeDatabase.memory());
      addTearDown(database.close);
      final planId = await database.dailyPlanDao.insertDailyPlan(
        DailyPlanCompanion.insert(
          date: drift.Value(DateTime.now()),
          targetCigarettes: const drift.Value(0),
          status: Status.inProgress,
        ),
      );
      await database.planedCigarreteDao.insertPlanedCigarrete(
        PlanedCigarreteCompanion.insert(
          planId: 999,
          planedTime: DateTime.now().subtract(const Duration(days: 1)),
          status: CigarreteStatus.smoked,
        ),
      );

      final created = await SmokeFreeRecoveryService(
        database,
      ).createTemporaryPlan(now: DateTime.now().copyWith(hour: 10, minute: 0));
      final today = await database.dailyPlanDao.getTodayPlan();
      final historical = await database.planedCigarreteDao.getForPlanId(999);

      expect(created, greaterThan(0));
      expect(today!.id, planId);
      expect(today.targetCigarettes, created);
      expect(historical.single.status, CigarreteStatus.smoked);
    },
  );
}

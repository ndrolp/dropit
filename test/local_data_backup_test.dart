import 'package:drift/drift.dart' as drift;
import 'package:drift/native.dart';
import 'package:dropit/core/data/local_data_backup.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/daily_plan.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('backup rejects unsupported or incomplete JSON', () {
    expect(
      () => LocalDataBackup.fromJson('{"version": 99}'),
      throwsFormatException,
    );
    expect(
      () => LocalDataBackup.fromJson('{"version": 1}'),
      throwsFormatException,
    );
  });

  test('exported backup can transactionally restore user data', () async {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    await database.userProfileDao.insertUserProfile(
      UserProfileCompanion.insert(
        cigarettesPerDay: const drift.Value(8),
        pricePerPack: const drift.Value(6),
        cigarettesPerPack: const drift.Value(20),
        firstCigarreteMinutes: const drift.Value(15),
      ),
    );
    final planId = await database.dailyPlanDao.insertDailyPlan(
      DailyPlanCompanion.insert(
        targetCigarettes: const drift.Value(3),
        status: Status.inProgress,
      ),
    );
    final exported = await LocalDataTransfer(database).exportBackup();
    await LocalDataTransfer(database).deleteAll();
    await LocalDataTransfer(database)
        .importBackup(LocalDataBackup.fromJson(exported.encode()));

    expect(
      (await database.userProfileDao.getAllUserProfiles())
          .single
          .cigarettesPerDay,
      8,
    );
    expect((await database.dailyPlanDao.getAllDailyPlans()).single.id, planId);
  });
}

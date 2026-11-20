import 'package:drift/drift.dart' as drift;
import 'package:drift/native.dart';
import 'package:dropit/core/data/local_data_backup.dart';
import 'package:dropit/core/models/smoking_window.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/daily_plan.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';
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
    expect(
      () => LocalDataBackup.fromJson('{"version": 2}'),
      throwsFormatException,
    );
  });

  test(
    'imports a v1 backup with the same upgrade as the v7 migration',
    () async {
      final database = AppDatabase(NativeDatabase.memory());
      addTearDown(database.close);
      const v1 = """{
      "version": 1,
      "userProfiles": [], "cravingEvents": [], "mealSchedules": [],
      "fagerstromResults": [], "appSettings": [],
      "dailyPlans": [{"id": 1, "date": "2026-10-01T00:00:00.000",
        "targetCigarettes": 4, "status": "inProgress"}],
      "plannedCigarettes": [
        {"id": 1, "planId": 1, "planedTime": "2026-10-01T09:00:00.000",
         "status": "smoked", "notes": null, "actionReason": null,
         "actualTime": "2026-10-01T09:05:00.000"},
        {"id": 2, "planId": 1, "planedTime": "2026-10-01T11:00:00.000",
         "status": "smoked", "notes": null, "actionReason": null,
         "actualTime": null},
        {"id": 3, "planId": 1, "planedTime": "2026-10-01T13:00:00.000",
         "status": "planed", "notes": null, "actionReason": null,
         "actualTime": null},
        {"id": 4, "planId": 1, "planedTime": "2026-10-01T15:00:00.000",
         "status": "missed", "notes": null, "actionReason": null,
         "actualTime": null}
      ],
      "smokingEvents": [
        {"id": 10, "timestampt": "2026-10-01T09:05:00.000", "planned": true,
         "trigger": "stress", "notes": ""},
        {"id": 11, "timestampt": "2026-10-01T10:00:00.000", "planned": false,
         "trigger": "coffee", "notes": ""}
      ]
    }""";

      await LocalDataTransfer(database)
          .importBackup(LocalDataBackup.fromJson(v1));

      final events = {
        for (final e in await database.smokingEventDao.getAllSmokingEvents())
          e.id: e,
      };
      expect(events[10]!.plannedCigaretteId, 1);
      expect(events[11]!.planned, isFalse);
      final backfilled = events.values.singleWhere(
        (e) => e.plannedCigaretteId == 2,
      );
      expect(backfilled.timestamp, DateTime(2026, 10, 1, 11));
      final statuses = {
        for (final c
            in await database.plannedCigaretteDao.getAllPlannedCigarettes())
          c.id: c.status,
      };
      expect(statuses[3], CigaretteStatus.scheduled);
      expect(statuses[4], CigaretteStatus.skipped);
      // Older backups predate Plan restarts.
      expect(
        (await database.dailyPlanDao.getAllDailyPlans()).single.restarted,
        isFalse,
      );
    },
  );

  test('imports a v3 backup profile with the default Smoking window', () async {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    const v3 = '''{
      "version": 3,
      "userProfiles": [{"id": 1, "cigarettesPerDay": 12, "pricePerPack": 6,
        "currencyCode": "EUR", "cigarettesPerPack": 20,
        "firstCigarreteMinutes": 15, "targetDate": null,
        "createdAt": "2026-10-01T00:00:00.000"}],
      "dailyPlans": [], "plannedCigarettes": [], "smokingEvents": [],
      "cravingEvents": [], "mealSchedules": [], "fagerstromResults": [],
      "appSettings": []
    }''';

    await LocalDataTransfer(database)
        .importBackup(LocalDataBackup.fromJson(v3));

    final profile = (await database.userProfileDao.getAllUserProfiles()).single;
    expect(profile.cigarettesPerDay, 12);
    expect(profile.smokingWindow, SmokingWindow.defaultWindow);
    expect(profile.taperPace, 'normal');
    expect(profile.goalCigarettes, 0);
  });

  test('exported backup can transactionally restore user data', () async {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    await database.userProfileDao.insertUserProfile(
      UserProfileCompanion.insert(
        cigarettesPerDay: const drift.Value(8),
        pricePerPack: const drift.Value(6),
        cigarettesPerPack: const drift.Value(20),
        firstCigaretteMinute: const drift.Value(9 * 60),
        lastCigaretteMinute: const drift.Value(21 * 60),
        taperPace: const drift.Value('gentle'),
        goalCigarettes: const drift.Value(5),
      ),
    );
    final planId = await database.dailyPlanDao.insertDailyPlan(
      DailyPlanCompanion.insert(
        targetCigarettes: const drift.Value(3),
        status: Status.inProgress,
        restarted: const drift.Value(true),
      ),
    );
    final exported = await LocalDataTransfer(database).exportBackup();
    await LocalDataTransfer(database).deleteAll();
    await LocalDataTransfer(database)
        .importBackup(LocalDataBackup.fromJson(exported.encode()));

    final profile = (await database.userProfileDao.getAllUserProfiles()).single;
    expect(profile.cigarettesPerDay, 8);
    expect(
      profile.smokingWindow,
      const SmokingWindow(firstMinute: 9 * 60, lastMinute: 21 * 60),
    );
    expect(profile.taperPace, 'gentle');
    expect(profile.goalCigarettes, 5);
    final plan = (await database.dailyPlanDao.getAllDailyPlans()).single;
    expect(plan.id, planId);
    expect(plan.restarted, isTrue);
  });
}

import 'package:drift/drift.dart' as drift;
import 'package:drift/native.dart';
import 'package:dropit/core/models/daily_plan_taper.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/daily_plan.dart';
import 'package:dropit/domain/smoking_tracker.dart';
import 'package:dropit/domain/today_snapshot.dart';
import 'package:flutter_test/flutter_test.dart';

class RecordingNotifications implements PlanNotifications {
  int syncs = 0;

  @override
  Future<void> sync(AppDatabase database) async => syncs++;
}

void main() {
  late AppDatabase db;
  late RecordingNotifications notifications;
  late DateTime now;
  late SmokingTracker tracker;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    notifications = RecordingNotifications();
    now = DateTime(2026, 10, 10, 9);
    tracker = SmokingTracker(
      db,
      notifications: notifications,
      clock: () => now,
    );
    await db.userProfileDao.insertUserProfile(
      const UserProfileCompanion(cigarettesPerDay: drift.Value(20)),
    );
  });
  tearDown(() => db.close());

  DateTime daysAgo(int days) =>
      DateTime(now.year, now.month, now.day - days, 10);

  /// A Daily plan [days] back at [target] on which [smoked] Smoking events
  /// fell.
  Future<void> day(int days, {int target = 0, int smoked = 0}) async {
    await db.dailyPlanDao.insertDailyPlan(
      DailyPlanCompanion.insert(
        date: drift.Value(daysAgo(days)),
        targetCigarettes: drift.Value(target),
        status: Status.inProgress,
      ),
    );
    for (var i = 0; i < smoked; i++) {
      await tracker.recordSmoke(at: daysAgo(days).add(Duration(minutes: i)));
    }
  }

  Future<int?> targetOn(DateTime day) async =>
      (await db.dailyPlanDao.getPlanForDay(day))?.targetCigarettes;

  DateTime tomorrow() => DateTime(now.year, now.month, now.day + 1, 9);

  test('sets tomorrow\'s Daily plan target to the average over the last 7 '
      'days with a Daily plan, rounded up, and leaves today as it '
      'is', () async {
    // 10 Smoking events over the 3 days with a Daily plan: 3.3 a day. The
    // smoke on a day without one is left out.
    await day(7, smoked: 3);
    await day(5, smoked: 2);
    await day(3, smoked: 5);
    await tracker.recordSmoke(at: daysAgo(4));
    await tracker.startDay();
    final todayBefore = await db.dailyPlanDao.getPlanForDay(now);

    await tracker.restartPlan();

    expect(await targetOn(tomorrow()), 4);
    expect(await db.dailyPlanDao.getPlanForDay(now), todayBefore);
  });

  test('the fresh taper carries on from the restart target', () async {
    await tracker.changeTaperPace(TaperPace.fast);
    for (var back = 7; back >= 1; back--) {
      await day(back, smoked: 3);
    }
    await tracker.startDay();
    expect(await targetOn(now), 0);

    expect(await tracker.restartPlan(), 3);

    now = tomorrow();
    await tracker.startDay();
    expect(await targetOn(now), 3);
    expect(
      (await db.plannedCigaretteDao.getForPlanId(
        (await db.dailyPlanDao.getPlanForDay(now))!.id,
      )).length,
      3,
    );

    // One On-target day at the restart target steps down at a fast pace.
    for (var i = 0; i < 2; i++) {
      await tracker.recordSmoke(at: now.add(Duration(minutes: i)));
    }
    final planned = await db.plannedCigaretteDao.getForPlanId(
      (await db.dailyPlanDao.getPlanForDay(now))!.id,
    );
    await tracker.resolveAll(planned.map((c) => c.id), const Skipped());
    now = tomorrow();
    await tracker.startDay();
    expect(await targetOn(now), 2);
  });

  test('starts a fresh On-target run even at the previous target', () async {
    // 21 Smoking events over the last 7 days: a restart target of 3, the
    // same as today's. Day 1 began a run at 3 that today carries on.
    for (final (back, smoked) in [(7, 3), (6, 3), (5, 3), (4, 3), (3, 2)]) {
      await day(back, target: 3, smoked: smoked);
    }
    await day(2, target: 3, smoked: 4);
    await day(1, target: 3, smoked: 3);
    await tracker.startDay();
    expect(await targetOn(now), 3);

    expect(await tracker.restartPlan(), 3);

    Future<void> skipTodayAndMoveOn() async {
      final plan = (await db.dailyPlanDao.getPlanForDay(now))!;
      await tracker.resolveAll(
        (await db.plannedCigaretteDao.getForPlanId(plan.id)).map((c) => c.id),
        const Skipped(),
      );
      now = tomorrow();
      await tracker.startDay();
    }

    // Today and the restart day are On-target; with day 1 that would be 3
    // in a row, but the restart cut the run to the restart day alone.
    await skipTodayAndMoveOn();
    await skipTodayAndMoveOn();
    expect(await targetOn(now), 3);
  });

  test('restarting again before tomorrow replaces the stored plan', () async {
    await day(2);
    await day(1, smoked: 7);
    await tracker.startDay();
    expect(await tracker.restartPlan(), 4);
    await tracker.recordSmoke(at: daysAgo(2));
    await tracker.recordSmoke(at: daysAgo(2));
    await tracker.recordSmoke(at: daysAgo(2));
    await tracker.recordSmoke(at: daysAgo(2));
    await tracker.recordSmoke(at: daysAgo(2));
    await tracker.recordSmoke(at: daysAgo(2));
    await tracker.recordSmoke(at: daysAgo(2));

    expect(await tracker.restartPlan(), 7);

    final tomorrowPlan = (await db.dailyPlanDao.getPlanForDay(tomorrow()))!;
    expect(tomorrowPlan.targetCigarettes, 7);
    expect(
      (await db.plannedCigaretteDao.getForPlanId(tomorrowPlan.id)).length,
      7,
    );
    expect(
      (await db.plannedCigaretteDao.getAllPlannedCigarettes()).where(
        (c) => c.planId != tomorrowPlan.id,
      ),
      isEmpty,
    );
  });

  group('suggestion', () {
    test('is offered on a zero-target plan after 3 lapse days in the last '
        '7, until the user restarts', () async {
      await day(8, smoked: 4);
      await day(5, smoked: 1);
      await day(2, smoked: 2);
      await day(1);
      await tracker.startDay();
      expect((await loadTodaySnapshot(db, now)).suggestsPlanRestart, isFalse);

      await tracker.recordSmoke(at: now);
      expect((await loadTodaySnapshot(db, now)).suggestsPlanRestart, isTrue);

      await tracker.restartPlan();
      final today = await loadTodaySnapshot(db, now);
      expect(today.suggestsPlanRestart, isFalse);
      expect(today.restartTarget, 1);
    });
  });
}

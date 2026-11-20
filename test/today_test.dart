import 'package:drift/drift.dart' as drift;
import 'package:drift/native.dart';
import 'package:dropit/core/models/daily_plan_taper.dart';
import 'package:dropit/core/models/planner_advice.dart';
import 'package:dropit/core/models/smoking_window.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/daily_plan.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';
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

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    notifications = RecordingNotifications();
    now = DateTime(2026, 10, 1, 9);
    tracker = SmokingTracker(
      db,
      notifications: notifications,
      clock: () => now,
    );
  });
  tearDown(() => db.close());

  Future<int> plan(DateTime day, {int target = 2}) =>
      db.dailyPlanDao.insertDailyPlan(
        DailyPlanCompanion.insert(
          date: drift.Value(day),
          targetCigarettes: drift.Value(target),
          status: Status.inProgress,
        ),
      );

  Future<int> cigarette(int planId, CigaretteStatus status, DateTime at) =>
      db.plannedCigaretteDao.insertPlannedCigarette(
        PlannedCigaretteCompanion.insert(
          planId: planId,
          plannedTime: at,
          status: status,
        ),
      );

  Future<CigaretteStatus> statusOf(int id) async =>
      (await db.plannedCigaretteDao.getById(id))!.status;

  group('startDay', () {
    test(
      'creates today\'s Daily plan with Scheduled cigarettes once',
      () async {
        await tracker.startDay();
        await tracker.startDay();

        final plans = await db.dailyPlanDao.getAllDailyPlans();
        expect(plans, hasLength(1));
        final cigarettes = await db.plannedCigaretteDao.getForPlanId(
          plans.single.id,
        );
        expect(cigarettes, isNotEmpty);
        expect(
          cigarettes.every((c) => c.status == CigaretteStatus.scheduled),
          isTrue,
        );
        expect(notifications.syncs, 1);
      },
    );

    test('concurrent calls still create a single plan', () async {
      await Future.wait([tracker.startDay(), tracker.startDay()]);

      expect(await db.dailyPlanDao.getAllDailyPlans(), hasLength(1));
    });

    test('turns only earlier Scheduled cigarettes into Pending '
        'confirmations', () async {
      final yesterday = now.subtract(const Duration(days: 1));
      final oldPlan = await plan(yesterday);
      final stale = await cigarette(
        oldPlan,
        CigaretteStatus.scheduled,
        yesterday,
      );
      final resolved = await cigarette(
        oldPlan,
        CigaretteStatus.smoked,
        yesterday,
      );
      final todayPlan = await plan(now);
      final earlierToday = await cigarette(
        todayPlan,
        CigaretteStatus.scheduled,
        now.subtract(const Duration(hours: 2)),
      );

      await tracker.startDay();

      expect(await statusOf(stale), CigaretteStatus.pendingConfirmation);
      expect(await statusOf(resolved), CigaretteStatus.smoked);
      expect(await statusOf(earlierToday), CigaretteStatus.scheduled);
      expect(await db.dailyPlanDao.getAllDailyPlans(), hasLength(2));
    });

    test('across midnight closes the old day and opens the new one', () async {
      now = DateTime(2026, 10, 1, 23, 59);
      await tracker.startDay();
      final first = (await db.dailyPlanDao.getPlanForDay(now))!;
      await cigarette(first.id, CigaretteStatus.scheduled, now);

      now = DateTime(2026, 10, 2, 0, 1);
      await tracker.startDay();

      expect(await db.dailyPlanDao.getAllDailyPlans(), hasLength(2));
      expect(
        (await db.plannedCigaretteDao.getForPlanId(first.id))
            .map((c) => c.status),
        everyElement(CigaretteStatus.pendingConfirmation),
      );
      final today = await loadTodaySnapshot(db, now);
      expect(today.plan!.id, isNot(first.id));
      expect(today.pendingConfirmations, greaterThan(0));
    });

    group('tapers the Daily plan target', () {
      setUp(() async {
        await db.userProfileDao.insertUserProfile(
          const UserProfileCompanion(cigarettesPerDay: drift.Value(20)),
        );
        await db.fagerstromResultDao.insertFagerstromResult(
          const FagerstromResultCompanion(score: drift.Value(7)),
        );
      });

      Future<int> todayTarget() async {
        await tracker.startDay();
        return (await db.dailyPlanDao.getPlanForDay(now))!.targetCigarettes;
      }

      test('first plan is Baseline minus the step', () async {
        expect(await todayTarget(), 19);
      });

      /// A fully resolved Daily plan [daysAgo] days back on which
      /// [smoked] Smoking events fell.
      Future<int> resolvedDay(
        int daysAgo, {
        int target = 10,
        int? smoked,
      }) async {
        final day = now.subtract(Duration(days: daysAgo)).copyWith(hour: 8);
        final id = await plan(day, target: target);
        for (var i = 0; i < (smoked ?? target); i++) {
          await tracker.recordSmoke(at: day.add(Duration(minutes: i)));
        }
        return id;
      }

      test('by default steps down only after 3 On-target days in a '
          'row', () async {
        await resolvedDay(3);
        await resolvedDay(2, smoked: 4);
        expect(await todayTarget(), 10);
      });

      test('by default steps down after 3 On-target days in a row', () async {
        await resolvedDay(3);
        await resolvedDay(2, smoked: 4);
        await resolvedDay(1);
        expect(await todayTarget(), 9);
      });

      Future<void> unresolvedDay(int daysAgo) async {
        final id = await resolvedDay(daysAgo, smoked: 12);
        await cigarette(
          id,
          CigaretteStatus.pendingConfirmation,
          now.subtract(Duration(days: daysAgo)),
        );
      }

      test('a day with open Pending confirmations does not count', () async {
        await resolvedDay(3);
        await resolvedDay(2);
        await unresolvedDay(1);
        expect(await todayTarget(), 10);
      });

      test('a day with open Pending confirmations does not reset the '
          'run', () async {
        await resolvedDay(4);
        await resolvedDay(3);
        await unresolvedDay(2);
        await resolvedDay(1);
        expect(await todayTarget(), 9);
      });

      /// A day [daysAgo] back with no Daily plan, on which the user smoked
      /// well over any target.
      Future<void> dayWithoutPlan(int daysAgo) async {
        final day = now.subtract(Duration(days: daysAgo)).copyWith(hour: 8);
        for (var i = 0; i < 25; i++) {
          await tracker.recordSmoke(at: day.add(Duration(minutes: i)));
        }
      }

      test('a day with no Daily plan does not count', () async {
        await resolvedDay(3);
        await resolvedDay(2);
        await dayWithoutPlan(1);
        expect(await todayTarget(), 10);
      });

      test('a day with no Daily plan does not reset the run', () async {
        await resolvedDay(4);
        await resolvedDay(3);
        await dayWithoutPlan(2);
        await resolvedDay(1);
        expect(await todayTarget(), 9);
      });

      test('a chosen fast Taper pace steps down after each On-target '
          'day', () async {
        await tracker.changeTaperPace(TaperPace.fast);
        await resolvedDay(1);
        expect(await todayTarget(), 9);
      });

      test('a gap of days without plans takes one step from the last '
          'plan', () async {
        await tracker.changeTaperPace(TaperPace.fast);
        final lastPlanDay = now.subtract(const Duration(days: 4));
        await plan(lastPlanDay, target: 10);
        for (var i = 0; i < 10; i++) {
          await tracker.recordSmoke(at: lastPlanDay.add(Duration(minutes: i)));
        }

        expect(await todayTarget(), 9);
      });

      test('holds the target when the last planned day went over it, '
          'counting unplanned smokes', () async {
        final yesterday = now.subtract(const Duration(days: 1));
        final planId = await plan(yesterday, target: 10);
        for (var i = 0; i < 10; i++) {
          final at = yesterday.add(Duration(minutes: i));
          final id = await cigarette(planId, CigaretteStatus.scheduled, at);
          await tracker.resolve(id, Smoked(at: at));
        }
        await tracker.recordSmoke(
          at: yesterday.add(const Duration(minutes: 30)),
        );

        expect(await todayTarget(), 10);
      });

      test('keeps the tapered target when the Smoking window fits fewer, '
          'and tapers the next day from it', () async {
        await tracker.changeTaperPace(TaperPace.fast);
        await tracker.changeSmokingWindow(
          const SmokingWindow(firstMinute: 18 * 60, lastMinute: 21 * 60),
        );
        await db.mealScheduleDao.insertMealSchedule(
          const MealScheduleCompanion(time: drift.Value(19.30)),
        );

        expect(await todayTarget(), 19);
        final placed = await db.plannedCigaretteDao.getForPlanId(
          (await db.dailyPlanDao.getPlanForDay(now))!.id,
        );
        expect(placed.map((c) => c.plannedTime), [
          DateTime(2026, 10, 1, 18),
          DateTime(2026, 10, 1, 18, 30),
          DateTime(2026, 10, 1, 20, 30),
          DateTime(2026, 10, 1, 21),
        ]);
        for (final c in placed) {
          await tracker.resolve(c.id, const Skipped());
        }

        now = now.add(const Duration(days: 1));
        expect(await todayTarget(), 18);
      });

      test('a Fagerström change applies from the next step on, not to past '
          'steps', () async {
        await tracker.changeTaperPace(TaperPace.fast);
        await plan(now.subtract(const Duration(days: 2)), target: 19);
        await plan(now.subtract(const Duration(days: 1)), target: 18);
        await db.fagerstromResultDao.insertFagerstromResult(
          const FagerstromResultCompanion(score: drift.Value(1)),
        );

        expect(await todayTarget(), 15);
      });

      test('a zero-target plan stays zero after its Recovery allowance was '
          'smoked', () async {
        final yesterday = now
            .subtract(const Duration(days: 1))
            .copyWith(hour: 9);
        final planId = await plan(yesterday, target: 0);
        await SmokingTracker(
          db,
          notifications: notifications,
          clock: () => yesterday,
        ).addRecoveryAllowance();
        for (final c in await db.plannedCigaretteDao.getForPlanId(planId)) {
          await tracker.resolve(c.id, const Smoked());
        }

        expect(await todayTarget(), 0);
      });

      test('a zero-target plan is followed by a zero-target plan', () async {
        await plan(now.subtract(const Duration(days: 1)), target: 0);

        expect(await todayTarget(), 0);
      });

      group('toward the Goal', () {
        setUp(() => tracker.changeTaperPace(TaperPace.fast));

        test('a Reduce Goal stops the taper at its N', () async {
          await tracker.changeGoal(const Goal.reduceTo(10));
          await resolvedDay(1, target: 10);

          expect(await todayTarget(), 10);
        });

        test('switching from Quit to a higher Reduce Goal holds the current '
            'target and keeps today\'s', () async {
          await resolvedDay(1, target: 3);
          expect(await todayTarget(), 2);

          await tracker.changeGoal(const Goal.reduceTo(8));
          expect(
            (await db.dailyPlanDao.getPlanForDay(now))!.targetCigarettes,
            2,
          );
          await tracker.resolveAll([
            for (final c in await db.plannedCigaretteDao.getForPlanId(
              (await db.dailyPlanDao.getPlanForDay(now))!.id,
            ))
              c.id,
          ], const Skipped());
          now = now.add(const Duration(days: 1));

          expect(await todayTarget(), 2);
        });

        test('switching from Reduce to Quit resumes tapering from the '
            'current target', () async {
          await tracker.changeGoal(const Goal.reduceTo(5));
          await resolvedDay(1, target: 5);
          expect(await todayTarget(), 5);

          await tracker.changeGoal(const Goal.quit());
          for (final c in await db.plannedCigaretteDao.getForPlanId(
            (await db.dailyPlanDao.getPlanForDay(now))!.id,
          )) {
            await tracker.resolve(c.id, const Smoked());
          }
          now = now.add(const Duration(days: 1));

          expect(await todayTarget(), 4);
        });
      });
    });
  });

  test('regenerateToday keeps resolved cigarettes and the target, and '
      'reschedules the rest from now on', () async {
    final planId = await plan(now, target: 4);
    final smoked = await cigarette(
      planId,
      CigaretteStatus.smoked,
      now.subtract(const Duration(hours: 1)),
    );
    await cigarette(
      planId,
      CigaretteStatus.scheduled,
      now.add(const Duration(hours: 1)),
    );
    await cigarette(
      planId,
      CigaretteStatus.scheduled,
      now.add(const Duration(hours: 2)),
    );

    await tracker.regenerateToday();

    final cigarettes = await db.plannedCigaretteDao.getForPlanId(planId);
    expect(cigarettes.where((c) => c.id == smoked), hasLength(1));
    final scheduled = cigarettes.where(
      (c) => c.status == CigaretteStatus.scheduled,
    );
    expect(scheduled.length, lessThanOrEqualTo(3));
    expect(scheduled.every((c) => !c.plannedTime.isBefore(now)), isTrue);
    expect((await db.dailyPlanDao.getPlanForDay(now))!.targetCigarettes, 4);
    expect(notifications.syncs, 1);
  });

  test(
    'regenerateToday gives every rescheduled cigarette fresh Advice',
    () async {
      // Strong Cravings around the clock on two recent days: any time today
      // earns the high-craving Advice.
      for (final daysAgo in [1, 2]) {
        final day = DateTime(now.year, now.month, now.day - daysAgo);
        for (var minute = 0; minute < 24 * 60; minute += 30) {
          await tracker.recordCraving(
            at: day.add(Duration(minutes: minute)),
            intensity: 8,
          );
        }
      }
      final planId = await plan(now, target: 2);
      for (final hours in [1, 2]) {
        await db.plannedCigaretteDao.insertPlannedCigarette(
          PlannedCigaretteCompanion.insert(
            planId: planId,
            plannedTime: now.add(Duration(hours: hours)),
            status: CigaretteStatus.scheduled,
            notes: const drift.Value(PlannerAdvice.afterMeal),
          ),
        );
      }

      await tracker.regenerateToday();

      final scheduled = await db.plannedCigaretteDao.getForPlanId(planId);
      expect(scheduled, isNotEmpty);
      expect(
        scheduled.map((c) => c.notes),
        everyElement(PlannerAdvice.highCraving),
      );
    },
  );

  group('loadTodaySnapshot', () {
    test('reads today at one instant without writing', () async {
      final today = await loadTodaySnapshot(db, now);

      expect(today.plan, isNull);
      expect(today.cigarettes, isEmpty);
      expect(await db.dailyPlanDao.getAllDailyPlans(), isEmpty);
    });

    test('counts today and leaves other days out', () async {
      await db.userProfileDao.insertUserProfile(
        UserProfileCompanion.insert(
          pricePerPack: const drift.Value(6),
          cigarettesPerPack: const drift.Value(20),
          currencyCode: const drift.Value('USD'),
        ),
      );
      final yesterday = now.subtract(const Duration(days: 1));
      final oldPlan = await plan(yesterday);
      await cigarette(oldPlan, CigaretteStatus.pendingConfirmation, yesterday);
      final todayPlan = await plan(now, target: 4);
      await cigarette(todayPlan, CigaretteStatus.smoked, now);
      await cigarette(todayPlan, CigaretteStatus.skipped, now);
      await cigarette(
        todayPlan,
        CigaretteStatus.scheduled,
        now.add(const Duration(hours: 3)),
      );
      for (final at in [now, yesterday]) {
        await db.smokingEventDao.insertSmokingEvent(
          SmokingEventCompanion(timestamp: drift.Value(at)),
        );
      }

      final today = await loadTodaySnapshot(db, now);

      expect(today.target, 4);
      expect(today.cigarettes, hasLength(3));
      expect(today.smoked, 1);
      expect(today.skipped, 1);
      expect(today.scheduled, hasLength(1));
      expect(today.unplanned, 1);
      expect(today.pendingConfirmations, 1);
      expect(today.pricePerCigarette, closeTo(0.3, 1e-9));
      expect(today.currencyCode, 'USD');
    });

    test(
      'measures progress against the Planned cigarettes, not the target',
      () async {
        final todayPlan = await plan(now, target: 19);
        await cigarette(todayPlan, CigaretteStatus.smoked, now);
        await cigarette(todayPlan, CigaretteStatus.smoked, now);
        await cigarette(todayPlan, CigaretteStatus.skipped, now);
        await cigarette(todayPlan, CigaretteStatus.skipped, now);

        final today = await loadTodaySnapshot(db, now);

        expect(today.target, 19);
        expect(today.planned, 4);
        expect(today.remaining, 0);
        expect(today.progressPercent, 100);
      },
    );

    test(
      'counts Recovery allowance cigarettes on a zero-target plan',
      () async {
        final todayPlan = await plan(now, target: 0);
        await cigarette(todayPlan, CigaretteStatus.skipped, now);
        await cigarette(
          todayPlan,
          CigaretteStatus.scheduled,
          now.add(const Duration(hours: 2)),
        );

        final today = await loadTodaySnapshot(db, now);

        expect(today.planned, 2);
        expect(today.remaining, 1);
        expect(today.progressPercent, 50);
      },
    );
  });
}

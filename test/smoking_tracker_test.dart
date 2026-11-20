import 'package:drift/drift.dart' as drift;
import 'package:drift/native.dart';
import 'package:dropit/core/models/planner_advice.dart';
import 'package:dropit/core/models/smoking_window.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/daily_plan.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';
import 'package:dropit/domain/progress_ledger.dart';
import 'package:dropit/domain/smoking_tracker.dart';
import 'package:dropit/domain/trigger.dart';
import 'package:flutter_test/flutter_test.dart';

class RecordingNotifications implements PlanNotifications {
  int syncs = 0;

  @override
  Future<void> sync(AppDatabase database) async => syncs++;
}

void main() {
  // Today-based so the DAO's own "today" queries agree with the fake clock.
  final today = DateTime.now();
  final now = DateTime(today.year, today.month, today.day, 12);

  late AppDatabase db;
  late RecordingNotifications notifications;
  late SmokingTracker tracker;
  late int planId;

  Future<int> cigarette(CigaretteStatus status, DateTime at) =>
      db.plannedCigaretteDao.insertPlannedCigarette(
        PlannedCigaretteCompanion.insert(
          planId: planId,
          plannedTime: at,
          status: status,
        ),
      );

  Future<PlannedCigaretteData> reload(int id) async =>
      (await db.plannedCigaretteDao.getById(id))!;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    notifications = RecordingNotifications();
    tracker = SmokingTracker(
      db,
      notifications: notifications,
      clock: () => now,
    );
    planId = await db.dailyPlanDao.insertDailyPlan(
      DailyPlanCompanion.insert(
        date: drift.Value(now),
        targetCigarettes: const drift.Value(3),
        status: Status.inProgress,
      ),
    );
  });
  tearDown(() => db.close());

  group('Smoked', () {
    test('marks a Scheduled cigarette smoked now and records a linked '
        'Smoking event', () async {
      final id = await cigarette(CigaretteStatus.scheduled, now);

      await tracker.resolve(
        id,
        const Smoked(trigger: Trigger.stress, notes: 'n'),
      );

      final smoked = await reload(id);
      expect(smoked.status, CigaretteStatus.smoked);
      expect(smoked.actualTime, now);
      final event = (await db.smokingEventDao.getAllSmokingEvents()).single;
      expect(event.plannedCigaretteId, id);
      expect(event.planned, isTrue);
      expect(event.timestamp, now);
      expect(event.trigger, 'stress');
      expect(event.notes, 'n');
      expect(notifications.syncs, 1);
    });

    test('uses the given time when the user says when they smoked', () async {
      final id = await cigarette(CigaretteStatus.scheduled, now);
      final at = now.subtract(const Duration(minutes: 20));

      await tracker.resolve(id, Smoked(at: at));

      expect((await reload(id)).actualTime, at);
      expect(
        (await db.smokingEventDao.getAllSmokingEvents()).single.timestamp,
        at,
      );
    });

    test(
      'times a confirmed Pending confirmation at its planned time',
      () async {
        final yesterday = now.subtract(const Duration(days: 1));
        final id = await cigarette(
          CigaretteStatus.pendingConfirmation,
          yesterday,
        );

        await tracker.resolve(id, const Smoked());

        expect((await reload(id)).actualTime, yesterday);
        expect(
          (await db.smokingEventDao.getAllSmokingEvents()).single.timestamp,
          yesterday,
        );
      },
    );
  });

  test('Skipped keeps the reason and records no Smoking event', () async {
    final id = await cigarette(CigaretteStatus.scheduled, now);

    await tracker.resolve(id, const Skipped(reason: 'walked instead'));

    final skipped = await reload(id);
    expect(skipped.status, CigaretteStatus.skipped);
    expect(skipped.actionReason, 'walked instead');
    expect(await db.smokingEventDao.getAllSmokingEvents(), isEmpty);
  });

  group('Delayed', () {
    test('counts from now when the cigarette is overdue', () async {
      final id = await cigarette(
        CigaretteStatus.scheduled,
        now.subtract(const Duration(hours: 1)),
      );

      await tracker.resolve(id, const Delayed(15));

      expect(
        (await reload(id)).plannedTime,
        now.add(const Duration(minutes: 15)),
      );
    });

    test('counts from the planned time when it is still ahead', () async {
      final planned = now.add(const Duration(hours: 1));
      final id = await cigarette(CigaretteStatus.scheduled, planned);

      await tracker.resolve(id, const Delayed(30, reason: 'meeting'));

      final delayed = await reload(id);
      expect(delayed.plannedTime, planned.add(const Duration(minutes: 30)));
      expect(delayed.actionReason, 'meeting');
      expect(delayed.status, CigaretteStatus.scheduled);
    });

    test('gives Advice for the new time when it lands after a meal', () async {
      await db.mealScheduleDao.insertMealSchedule(
        const MealScheduleCompanion(time: drift.Value(13.0)),
      );
      final id = await cigarette(CigaretteStatus.scheduled, now);

      await tracker.resolve(id, const Delayed(90));

      expect((await reload(id)).notes, PlannerAdvice.afterMeal);
    });

    test(
      'gives Advice for the new time when it lands on a craving time',
      () async {
        for (final daysAgo in [1, 2]) {
          await tracker.recordCraving(
            at: now
                .subtract(Duration(days: daysAgo))
                .copyWith(hour: 15, minute: 0),
            intensity: 8,
          );
        }
        final id = await cigarette(CigaretteStatus.scheduled, now);

        await tracker.resolve(id, const Delayed(180));

        expect((await reload(id)).notes, PlannerAdvice.highCraving);
      },
    );

    test('drops Advice that no longer fits the new time', () async {
      await db.mealScheduleDao.insertMealSchedule(
        const MealScheduleCompanion(time: drift.Value(11.0)),
      );
      final id = await db.plannedCigaretteDao.insertPlannedCigarette(
        PlannedCigaretteCompanion.insert(
          planId: planId,
          plannedTime: now,
          status: CigaretteStatus.scheduled,
          notes: const drift.Value(PlannerAdvice.afterMeal),
        ),
      );

      await tracker.resolve(id, const Delayed(120));

      expect((await reload(id)).notes, isEmpty);
    });
  });

  test('Rescheduled moves a Scheduled cigarette to the chosen time', () async {
    final id = await cigarette(CigaretteStatus.scheduled, now);
    final to = now.add(const Duration(hours: 3));

    await tracker.resolve(id, Rescheduled(to));

    expect((await reload(id)).plannedTime, to);
  });

  group('rejects', () {
    for (final status in [CigaretteStatus.smoked, CigaretteStatus.skipped]) {
      test('any Resolution of a ${status.name} cigarette', () async {
        final id = await cigarette(status, now);
        for (final resolution in [
          const Smoked(),
          const Skipped(),
          const Delayed(15),
          Rescheduled(now),
        ]) {
          await expectLater(
            tracker.resolve(id, resolution),
            throwsA(isA<ResolutionRejected>()),
          );
        }
        expect((await reload(id)).status, status);
        expect(notifications.syncs, 0);
      });
    }

    test('delaying or rescheduling a Pending confirmation', () async {
      final id = await cigarette(
        CigaretteStatus.pendingConfirmation,
        now.subtract(const Duration(days: 1)),
      );
      await expectLater(
        tracker.resolve(id, const Delayed(15)),
        throwsA(isA<ResolutionRejected>()),
      );
      await expectLater(
        tracker.resolve(id, Rescheduled(now)),
        throwsA(isA<ResolutionRejected>()),
      );
    });

    test('a missing cigarette', () async {
      await expectLater(
        tracker.resolve(404, const Skipped()),
        throwsA(
          isA<ResolutionRejected>().having((r) => r.status, 'status', isNull),
        ),
      );
    });
  });

  test('resolveAll is all-or-nothing', () async {
    final yesterday = now.subtract(const Duration(days: 1));
    final pending = await cigarette(
      CigaretteStatus.pendingConfirmation,
      yesterday,
    );
    final alreadySmoked = await cigarette(CigaretteStatus.smoked, yesterday);

    await expectLater(
      tracker.resolveAll([pending, alreadySmoked], const Smoked()),
      throwsA(isA<ResolutionRejected>()),
    );

    expect((await reload(pending)).status, CigaretteStatus.pendingConfirmation);
    expect(await db.smokingEventDao.getAllSmokingEvents(), isEmpty);
  });

  test(
    'resolveAll resolves every Pending confirmation and syncs once',
    () async {
      final yesterday = now.subtract(const Duration(days: 1));
      final first = await cigarette(
        CigaretteStatus.pendingConfirmation,
        yesterday,
      );
      final second = await cigarette(
        CigaretteStatus.pendingConfirmation,
        yesterday.add(const Duration(hours: 2)),
      );

      await tracker.resolveAll([first, second], const Smoked());

      final events = await db.smokingEventDao.getAllSmokingEvents();
      expect(
        events.map((e) => e.plannedCigaretteId),
        unorderedEquals([first, second]),
      );
      expect(notifications.syncs, 1);
    },
  );

  group('recordSmoke', () {
    test('records an Unplanned smoke', () async {
      final recorded = await tracker.recordSmoke(
        at: now,
        trigger: Trigger.coffee,
      );

      final event = (await db.smokingEventDao.getAllSmokingEvents()).single;
      expect(event.planned, isFalse);
      expect(event.trigger, 'coffee');
      expect(recorded.offerRecovery, isFalse);
      expect(notifications.syncs, 1);
    });

    test('offers recovery when it breaks today\'s zero-target plan', () async {
      final plan = (await db.dailyPlanDao.getPlanForDay(now))!;
      await db.dailyPlanDao.updateDailyPlan(plan.copyWith(targetCigarettes: 0));

      expect((await tracker.recordSmoke(at: now)).offerRecovery, isTrue);
      expect(
        (await tracker.recordSmoke(at: now.subtract(const Duration(days: 1))))
            .offerRecovery,
        isFalse,
      );
    });

    test('does not offer recovery again once today has a Recovery '
        'allowance', () async {
      final plan = (await db.dailyPlanDao.getPlanForDay(now))!;
      await db.dailyPlanDao.updateDailyPlan(plan.copyWith(targetCigarettes: 0));
      tracker = SmokingTracker(
        db,
        notifications: notifications,
        clock: () => now.copyWith(hour: 10),
      );
      await tracker.recordSmoke(at: now.copyWith(hour: 9));
      await tracker.addRecoveryAllowance();

      expect(
        (await tracker.recordSmoke(at: now.copyWith(hour: 10))).offerRecovery,
        isFalse,
      );
    });
  });

  group('addRecoveryAllowance', () {
    test('adds a Recovery allowance to an empty zero-target plan for today, '
        'keeping its target at zero', () async {
      final plan = (await db.dailyPlanDao.getPlanForDay(now))!;
      await db.dailyPlanDao.updateDailyPlan(plan.copyWith(targetCigarettes: 0));
      final historical = await db.plannedCigaretteDao.insertPlannedCigarette(
        PlannedCigaretteCompanion.insert(
          planId: 999,
          plannedTime: now.subtract(const Duration(days: 1)),
          status: CigaretteStatus.smoked,
        ),
      );
      tracker = SmokingTracker(
        db,
        notifications: notifications,
        clock: () => now.copyWith(hour: 10),
      );

      final created = await tracker.addRecoveryAllowance();

      expect(created, greaterThan(0));
      expect((await db.dailyPlanDao.getPlanForDay(now))!.targetCigarettes, 0);
      expect(
        await db.plannedCigaretteDao.getForPlanId(planId),
        hasLength(created),
      );
      expect((await reload(historical)).status, CigaretteStatus.smoked);
      expect(notifications.syncs, 1);
    });

    test('gives each Planned cigarette Advice for its time', () async {
      final plan = (await db.dailyPlanDao.getPlanForDay(now))!;
      await db.dailyPlanDao.updateDailyPlan(plan.copyWith(targetCigarettes: 0));
      await db.mealScheduleDao.insertMealSchedule(
        const MealScheduleCompanion(time: drift.Value(15.0)),
      );
      tracker = SmokingTracker(
        db,
        notifications: notifications,
        clock: () => now.copyWith(hour: 10),
      );

      expect(await tracker.addRecoveryAllowance(), 1);

      final recovery = (await db.plannedCigaretteDao.getForPlanId(planId))
          .single;
      expect(recovery.plannedTime, now.copyWith(hour: 16, minute: 15));
      expect(recovery.notes, PlannerAdvice.afterMeal);
    });

    test('Smoke-free since counts a day with a Recovery allowance as a '
        'zero-target day', () async {
      final plan = (await db.dailyPlanDao.getPlanForDay(now))!;
      await db.dailyPlanDao.updateDailyPlan(plan.copyWith(targetCigarettes: 0));
      final lapse = now.copyWith(hour: 9, minute: 40);
      tracker = SmokingTracker(
        db,
        notifications: notifications,
        clock: () => now.copyWith(hour: 10),
      );
      await tracker.recordSmoke(at: lapse);

      await tracker.addRecoveryAllowance();

      final ledger = await loadProgressLedger(db, now.copyWith(hour: 10));
      expect(ledger.smokeFreeSince, lapse);
    });

    test(
      'regenerating today reschedules the remaining Recovery allowance',
      () async {
        await db.userProfileDao.insertUserProfile(
          UserProfileCompanion.insert(cigarettesPerDay: const drift.Value(6)),
        );
        final plan = (await db.dailyPlanDao.getPlanForDay(now))!;
        await db.dailyPlanDao.updateDailyPlan(
          plan.copyWith(targetCigarettes: 0),
        );
        SmokingTracker at(int hour) => SmokingTracker(
          db,
          notifications: notifications,
          clock: () => now.copyWith(hour: hour, minute: 0),
        );
        expect(await at(10).addRecoveryAllowance(), 3);
        final first = (await db.plannedCigaretteDao.getForPlanId(planId)).first;
        await at(12).resolve(first.id, const Smoked());

        await at(12).regenerateToday();

        final cigarettes = await db.plannedCigaretteDao.getForPlanId(planId);
        expect(
          cigarettes.where((c) => c.status == CigaretteStatus.scheduled),
          hasLength(2),
        );
        expect((await db.dailyPlanDao.getPlanForDay(now))!.targetCigarettes, 0);
      },
    );

    test('does nothing when today has a non-zero target', () async {
      expect(await tracker.addRecoveryAllowance(), 0);
      expect(notifications.syncs, 0);
    });
  });

  group('Smoking window', () {
    DateTime on(int hour, [int minute = 0]) =>
        now.copyWith(hour: hour, minute: minute);

    Future<void> profileWindow(SmokingWindow window) =>
        db.userProfileDao.insertUserProfile(
          UserProfileCompanion.insert(
            cigarettesPerDay: const drift.Value(6),
            firstCigaretteMinute: drift.Value(window.firstMinute),
            lastCigaretteMinute: drift.Value(window.lastMinute),
          ),
        );

    SmokingTracker at(DateTime time) =>
        SmokingTracker(db, notifications: notifications, clock: () => time);

    Future<List<PlannedCigaretteData>> scheduledToday() async => [
      for (final c in await db.plannedCigaretteDao.getForPlanId(planId))
        if (c.status == CigaretteStatus.scheduled) c,
    ];

    Matcher within(DateTime from, DateTime to) => everyElement(
      predicate<PlannedCigaretteData>(
        (c) => !c.plannedTime.isBefore(from) && !c.plannedTime.isAfter(to),
        'planned between $from and $to',
      ),
    );

    test('a new Daily plan places Planned cigarettes inside it', () async {
      await profileWindow(
        const SmokingWindow(firstMinute: 10 * 60, lastMinute: 14 * 60),
      );
      final tomorrow = now.add(const Duration(days: 1)).copyWith(hour: 6);

      await at(tomorrow).startDay();

      final plan = (await db.dailyPlanDao.getPlanForDay(tomorrow))!;
      final cigarettes = await db.plannedCigaretteDao.getForPlanId(plan.id);
      expect(cigarettes, isNotEmpty);
      expect(
        cigarettes,
        within(tomorrow.copyWith(hour: 10), tomorrow.copyWith(hour: 14)),
      );
    });

    test('regenerating today places what is left between the next half '
        'hour and the last cigarette time', () async {
      await profileWindow(
        const SmokingWindow(firstMinute: 8 * 60, lastMinute: 14 * 60),
      );
      await cigarette(CigaretteStatus.smoked, on(9));
      await cigarette(CigaretteStatus.scheduled, on(20));

      await at(on(12, 10)).regenerateToday();

      final scheduled = await scheduledToday();
      expect(scheduled, hasLength(2));
      expect(scheduled, within(on(12, 30), on(14)));
    });

    test('the Recovery allowance ends at the last cigarette time', () async {
      await profileWindow(
        const SmokingWindow(firstMinute: 8 * 60, lastMinute: 13 * 60),
      );
      final plan = (await db.dailyPlanDao.getPlanForDay(now))!;
      await db.dailyPlanDao.updateDailyPlan(plan.copyWith(targetCigarettes: 0));

      expect(await at(on(10)).addRecoveryAllowance(), greaterThan(0));
      expect(await scheduledToday(), within(on(10), on(13)));
    });

    test('changing it saves the profile and reschedules only today\'s '
        'Scheduled cigarettes', () async {
      await profileWindow(SmokingWindow.defaultWindow);
      final smoked = await cigarette(CigaretteStatus.smoked, on(9));
      await cigarette(CigaretteStatus.scheduled, on(20));
      const narrower = SmokingWindow(firstMinute: 7 * 60, lastMinute: 16 * 60);

      await tracker.changeSmokingWindow(narrower);

      expect(
        (await db.userProfileDao.getLastUserProfile())!.smokingWindow,
        narrower,
      );
      final scheduled = await scheduledToday();
      expect(scheduled, hasLength(2));
      expect(scheduled, within(on(12), on(16)));
      expect((await reload(smoked)).plannedTime, on(9));
    });

    test('changing it without a profile creates none', () async {
      await tracker.changeSmokingWindow(
        const SmokingWindow(firstMinute: 7 * 60, lastMinute: 16 * 60),
      );

      expect(await db.userProfileDao.getLastUserProfile(), isNull);
    });

    test('saving the profile creates it with the Smoking window', () async {
      const window = SmokingWindow(firstMinute: 7 * 60, lastMinute: 16 * 60);

      await tracker.saveProfile(
        const UserProfileCompanion(cigarettesPerDay: drift.Value(12)),
        window: window,
      );

      final profile = (await db.userProfileDao.getLastUserProfile())!;
      expect(profile.cigarettesPerDay, 12);
      expect(profile.smokingWindow, window);
    });

    test('saving the profile rejects an invalid Smoking window', () async {
      await expectLater(
        tracker.saveProfile(
          const UserProfileCompanion(cigarettesPerDay: drift.Value(12)),
          window: const SmokingWindow(firstMinute: 20 * 60, lastMinute: 4 * 60),
        ),
        throwsA(isA<InvalidSmokingWindow>()),
      );

      expect(await db.userProfileDao.getLastUserProfile(), isNull);
    });

    test('widening it refills today toward the target', () async {
      await profileWindow(
        const SmokingWindow(firstMinute: 11 * 60, lastMinute: 12 * 60),
      );
      await cigarette(CigaretteStatus.smoked, on(9));
      await at(on(12)).regenerateToday();
      expect(await scheduledToday(), hasLength(1));

      await at(on(12)).changeSmokingWindow(
        const SmokingWindow(firstMinute: 8 * 60, lastMinute: 20 * 60),
      );

      expect(await scheduledToday(), hasLength(2));
    });

    test('rejects a last cigarette time that is not after the first', () async {
      await profileWindow(SmokingWindow.defaultWindow);
      final scheduled = await cigarette(CigaretteStatus.scheduled, on(20));

      await expectLater(
        tracker.changeSmokingWindow(
          const SmokingWindow(firstMinute: 20 * 60, lastMinute: 4 * 60),
        ),
        throwsA(isA<InvalidSmokingWindow>()),
      );

      expect(
        (await db.userProfileDao.getLastUserProfile())!.smokingWindow,
        SmokingWindow.defaultWindow,
      );
      expect((await reload(scheduled)).plannedTime, on(20));
    });
  });

  test('recordCraving stores the Craving', () async {
    await tracker.recordCraving(at: now, intensity: 7, trigger: Trigger.stress);

    final craving = (await db.cravingEventsDao.getAllCravingEvents()).single;
    expect(craving.intensity, 7);
    expect(craving.trigger, 'stress');
    expect(craving.timestamp, now);
  });

  test('recordCraving stores whether the Craving was Resisted', () async {
    await tracker.recordCraving(at: now, intensity: 4, resisted: true);
    await tracker.recordCraving(at: now, intensity: 6);

    final cravings = await db.cravingEventsDao.getAllCravingEvents();
    expect(cravings.map((c) => c.resisted), [true, false]);
  });

  group('smokeNow', () {
    test(
      'records an Unplanned smoke when the Next cigarette is hours away',
      () async {
        final next = await cigarette(
          CigaretteStatus.scheduled,
          now.add(const Duration(hours: 4)),
        );

        await tracker.smokeNow(trigger: Trigger.stress, notes: 'n');

        expect((await reload(next)).status, CigaretteStatus.scheduled);
        final event = (await db.smokingEventDao.getAllSmokingEvents()).single;
        expect(event.planned, isFalse);
        expect(event.timestamp, now);
        expect(event.trigger, 'stress');
        expect(event.notes, 'n');
      },
    );

    test(
      'resolves the Next cigarette as Smoked when it is 30 minutes away',
      () async {
        final next = await cigarette(
          CigaretteStatus.scheduled,
          now.add(const Duration(minutes: 30)),
        );

        await tracker.smokeNow();

        final smoked = await reload(next);
        expect(smoked.status, CigaretteStatus.smoked);
        expect(smoked.actualTime, now);
        final event = (await db.smokingEventDao.getAllSmokingEvents()).single;
        expect(event.plannedCigaretteId, next);
      },
    );

    test('records an Unplanned smoke when the Next cigarette is 31 minutes '
        'away', () async {
      final next = await cigarette(
        CigaretteStatus.scheduled,
        now.add(const Duration(minutes: 31)),
      );

      await tracker.smokeNow();

      expect((await reload(next)).status, CigaretteStatus.scheduled);
      expect(
        (await db.smokingEventDao.getAllSmokingEvents()).single.planned,
        isFalse,
      );
    });

    test('resolves a Next cigarette whose planned time has passed', () async {
      final passed = await cigarette(
        CigaretteStatus.scheduled,
        now.subtract(const Duration(hours: 2)),
      );
      final later = await cigarette(
        CigaretteStatus.scheduled,
        now.add(const Duration(hours: 3)),
      );

      await tracker.smokeNow();

      final smoked = await reload(passed);
      expect(smoked.status, CigaretteStatus.smoked);
      expect(smoked.actualTime, now);
      expect((await reload(later)).status, CigaretteStatus.scheduled);
    });

    test(
      'ignores resolved cigarettes when finding the Next cigarette',
      () async {
        final skipped = await cigarette(CigaretteStatus.skipped, now);

        await tracker.smokeNow();

        expect((await reload(skipped)).status, CigaretteStatus.skipped);
        expect(
          (await db.smokingEventDao.getAllSmokingEvents()).single.planned,
          isFalse,
        );
      },
    );
  });
}

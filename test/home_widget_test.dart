import 'package:drift/drift.dart' as drift;
import 'package:drift/native.dart';
import 'package:dropit/core/services/home_widget_sync.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/daily_plan.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';
import 'package:dropit/domain/smoking_tracker.dart';
import 'package:flutter_test/flutter_test.dart';

class RecordingWidgetStore implements HomeWidgetStore {
  Map<String, String>? shown;

  @override
  Future<void> show(Map<String, String> data) async => shown = data;
}

void main() {
  // Today-based so the DAO's own "today" queries agree with the fake clock.
  final today = DateTime.now();
  final now = DateTime(today.year, today.month, today.day, 12);

  late AppDatabase db;
  late RecordingWidgetStore store;
  late HomeWidgetSync sync;

  Future<int> plan({int target = 3}) => db.dailyPlanDao.insertDailyPlan(
    DailyPlanCompanion.insert(
      date: drift.Value(now),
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

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    await db.appSettingsDao.saveLocaleCode('en');
    store = RecordingWidgetStore();
    sync = HomeWidgetSync(store, clock: () => now);
  });
  tearDown(() => db.close());

  test('shows the Next cigarette time with both buttons', () async {
    final id = await plan();
    await cigarette(id, CigaretteStatus.smoked, now.subtract(_h(3)));
    await cigarette(id, CigaretteStatus.scheduled, now.add(_h(1)));
    await cigarette(id, CigaretteStatus.scheduled, now.add(_h(5)));

    await sync.sync(db);

    expect(store.shown, {
      'title': 'Next cigarette',
      'headline': '13:00',
      'caption': '2 left today',
      'smoked': 'Smoked',
      'craving': 'Craving',
    });
  });

  test('says the day is done once no Planned cigarette is Scheduled', () async {
    final id = await plan();
    await cigarette(id, CigaretteStatus.smoked, now.subtract(_h(3)));
    await cigarette(id, CigaretteStatus.skipped, now.subtract(_h(1)));

    await sync.sync(db);

    expect(store.shown, containsPair('headline', 'Day done'));
    expect(
      store.shown,
      containsPair('caption', 'No more cigarettes planned today'),
    );
  });

  test(
    'says no cigarettes are planned on a zero-target day in progress',
    () async {
      await plan(target: 0);

      await sync.sync(db);

      expect(
        store.shown,
        containsPair('headline', 'No cigarettes planned today'),
      );
      expect(store.shown, containsPair('caption', "Today's target is zero"));
    },
  );

  test('still shows a Recovery allowance on a zero-target day', () async {
    final id = await plan(target: 0);
    await cigarette(id, CigaretteStatus.scheduled, now.add(_h(2)));

    await sync.sync(db);

    expect(store.shown, containsPair('headline', '14:00'));
  });

  test('asks to open the app before there is a Daily plan', () async {
    await sync.sync(db);

    expect(store.shown, containsPair('headline', 'Open Dropit'));
    expect(
      store.shown,
      containsPair(
        'caption',
        'Set up your plan to see your Next cigarette here',
      ),
    );
  });

  test('uses the language chosen in the app', () async {
    await db.appSettingsDao.saveLocaleCode('es');
    final id = await plan();
    await cigarette(id, CigaretteStatus.scheduled, now.add(_h(1)));

    await sync.sync(db);

    expect(store.shown, containsPair('title', 'Próximo cigarrillo'));
    expect(store.shown, containsPair('caption', 'Queda 1 hoy'));
    expect(store.shown, containsPair('smoked', 'Lo fumé'));
  });

  group('buttons', () {
    late SmokingTracker tracker;
    late int cravingOpened;

    Future<void> tap(Uri? uri) => handleHomeWidgetLaunch(
      uri,
      tracker: tracker,
      openCraving: () => cravingOpened++,
    );

    setUp(() {
      cravingOpened = 0;
      tracker = SmokingTracker(
        db,
        notifications: PlanSyncs([sync]),
        clock: () => now,
      );
    });

    test('Smoked uses up a Next cigarette that is due', () async {
      final id = await plan();
      final due = await cigarette(
        id,
        CigaretteStatus.scheduled,
        now.add(const Duration(minutes: 10)),
      );

      await tap(HomeWidgetAction.smoked.uri);

      final after = await db.plannedCigaretteDao.getById(due);
      expect(after!.status, CigaretteStatus.smoked);
      expect(store.shown, containsPair('headline', 'Day done'));
    });

    test('Smoked far from the Next cigarette is an Unplanned smoke', () async {
      final id = await plan();
      final later = await cigarette(
        id,
        CigaretteStatus.scheduled,
        now.add(_h(4)),
      );

      await tap(HomeWidgetAction.smoked.uri);

      final after = await db.plannedCigaretteDao.getById(later);
      expect(after!.status, CigaretteStatus.scheduled);
      expect(
        await db.smokingEventDao.getUnplannedEventsForDate(now),
        hasLength(1),
      );
      expect(store.shown, containsPair('headline', '16:00'));
    });

    test('Craving opens the Craving flow without recording anything', () async {
      await plan();

      await tap(HomeWidgetAction.craving.uri);

      expect(cravingOpened, 1);
      expect(await db.smokingEventDao.getAllSmokingEvents(), isEmpty);
    });

    test('tapping the widget elsewhere just opens the app', () async {
      await plan();

      await tap(null);
      await tap(Uri.parse('dropit://widget'));

      expect(cravingOpened, 0);
      expect(await db.smokingEventDao.getAllSmokingEvents(), isEmpty);
    });
  });
}

Duration _h(int hours) => Duration(hours: hours);

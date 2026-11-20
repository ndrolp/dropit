import 'package:drift/drift.dart' as drift;
import 'package:drift/native.dart';
import 'package:dropit/app/theme.dart';
import 'package:dropit/core/models/daily_plan_taper.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/daily_plan.dart';
import 'package:dropit/domain/clock.dart';
import 'package:dropit/domain/smoking_tracker.dart';
import 'package:dropit/domain/smoking_tracker_provider.dart';
import 'package:dropit/features/dashboard/dashboard_page.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class NoNotifications implements PlanNotifications {
  @override
  Future<void> sync(AppDatabase database) async {}
}

void main() {
  final now = DateTime(2026, 10, 4, 12);

  Future<void> pumpToday(WidgetTester tester, Goal goal) async {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    final tracker = SmokingTracker(
      database,
      notifications: NoNotifications(),
      clock: () => now,
    );
    await tester.runAsync(() async {
      await database.userProfileDao.insertUserProfile(
        const UserProfileCompanion(cigarettesPerDay: drift.Value(10)),
      );
      await tracker.changeGoal(goal);
      // Two finished days with an empty, fully resolved plan: both at Goal.
      for (final day in [2, 3]) {
        await database.dailyPlanDao.insertDailyPlan(
          DailyPlanCompanion(
            date: drift.Value(DateTime(2026, 10, day)),
            status: const drift.Value(Status.inProgress),
            targetCigarettes: const drift.Value(5),
          ),
        );
      }
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(database),
          clockProvider.overrideWithValue(() => now),
          smokingTrackerProvider.overrideWithValue(tracker),
        ],
        child: MaterialApp(
          theme: lightTheme,
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(body: DashboardPage()),
        ),
      ),
    );
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pumpAndSettle();
  }

  testWidgets('a Reduce Goal shows Days at Goal instead of health '
      'milestones', (tester) async {
    await pumpToday(tester, const Goal.reduceTo(5));

    expect(find.text('Days at goal'), findsOneWidget);
    expect(find.text('2 days at or under 5 a day'), findsOneWidget);
    expect(find.text('Health progress'), findsNothing);
  });

  testWidgets('the Quit Goal shows health milestones, not Days at Goal', (
    tester,
  ) async {
    await pumpToday(tester, const Goal.quit());

    expect(find.text('Health progress'), findsOneWidget);
    expect(find.text('Days at goal'), findsNothing);
  });
}

import 'package:drift/drift.dart' as drift;
import 'package:drift/native.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/daily_plan.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';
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
  testWidgets('a write from outside the page, like a notification action, '
      'updates the Today screen without navigating', (tester) async {
    final now = DateTime(2026, 10, 2, 12);
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    final tracker = SmokingTracker(
      database,
      notifications: NoNotifications(),
      clock: () => now,
    );
    final yesterday = await database.dailyPlanDao.insertDailyPlan(
      DailyPlanCompanion(
        date: drift.Value(DateTime(2026, 10, 1)),
        status: const drift.Value(Status.inProgress),
        targetCigarettes: const drift.Value(1),
      ),
    );
    final leftOver = await database.plannedCigaretteDao.insertPlannedCigarette(
      PlannedCigaretteCompanion(
        planId: drift.Value(yesterday),
        plannedTime: drift.Value(DateTime(2026, 10, 1, 21)),
        status: const drift.Value(CigaretteStatus.scheduled),
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(database),
          clockProvider.overrideWithValue(() => now),
          smokingTrackerProvider.overrideWithValue(tracker),
        ],
        child: const MaterialApp(
          locale: Locale('es'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: DashboardPage()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // startDay turned yesterday's leftover into a Pending confirmation.
    expect(find.textContaining('Revisar 1'), findsOneWidget);

    await tracker.resolve(leftOver, const Skipped());
    await tester.pumpAndSettle();

    expect(find.textContaining('Revisar 1'), findsNothing);
  });
}

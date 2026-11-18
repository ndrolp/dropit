import 'package:drift/drift.dart' as drift;
import 'package:drift/native.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/daily_plan.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';
import 'package:dropit/features/dashboard/pending_confirmations_page.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('bulk confirmation resolves all historical cigarettes', (
    tester,
  ) async {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    final planId = await database.dailyPlanDao.insertDailyPlan(
      DailyPlanCompanion(
        date: drift.Value(DateTime(2026, 10, 1)),
        status: const drift.Value(Status.inProgress),
        targetCigarettes: const drift.Value(2),
      ),
    );
    for (var id = 0; id < 2; id++) {
      await database.plannedCigaretteDao.insertPlannedCigarette(
        PlannedCigaretteCompanion(
          planId: drift.Value(planId),
          plannedTime: drift.Value(DateTime(2026, 10, 1, 9 + id)),
          status: const drift.Value(CigaretteStatus.pendingConfirmation),
        ),
      );
    }

    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(database)],
        child: const MaterialApp(
          locale: Locale('es'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: PendingConfirmationsPage(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Marcar todos omitidos'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirmar'));
    await tester.pumpAndSettle();

    expect(
      await database.plannedCigaretteDao.getPendingConfirmations(),
      isEmpty,
    );
  });

  group('grouped by day', () {
    late AppDatabase database;
    late Map<String, int> ids;

    /// Two days to review: Oct 1 at 09:00 and 13:00, Oct 2 at 10:00.
    Future<void> pump(WidgetTester tester) async {
      database = AppDatabase(NativeDatabase.memory());
      addTearDown(database.close);
      ids = {};
      for (final (day, hours) in [
        (1, [9, 13]),
        (2, [10]),
      ]) {
        final planId = await database.dailyPlanDao.insertDailyPlan(
          DailyPlanCompanion(
            date: drift.Value(DateTime(2026, 10, day)),
            status: const drift.Value(Status.inProgress),
            targetCigarettes: drift.Value(hours.length),
          ),
        );
        for (final hour in hours) {
          ids['$day@$hour'] = await database.plannedCigaretteDao
              .insertPlannedCigarette(
                PlannedCigaretteCompanion(
                  planId: drift.Value(planId),
                  plannedTime: drift.Value(DateTime(2026, 10, day, hour)),
                  status: const drift.Value(
                    CigaretteStatus.pendingConfirmation,
                  ),
                ),
              );
        }
      }
      await tester.pumpWidget(
        ProviderScope(
          overrides: [databaseProvider.overrideWithValue(database)],
          child: const MaterialApp(
            locale: Locale('en'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: PendingConfirmationsPage(),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    Future<CigaretteStatus?> status(String key) async =>
        (await database.plannedCigaretteDao.getById(ids[key]!))?.status;

    testWidgets('shows one grid per day, newest day first', (tester) async {
      await pump(tester);

      final oct2 = tester.getTopLeft(find.text('Friday, October 2, 2026'));
      final oct1 = tester.getTopLeft(find.text('Thursday, October 1, 2026'));
      expect(oct2.dy, lessThan(oct1.dy));
      expect(
        find.byKey(const ValueKey('review-day-2026-10-1')),
        findsOneWidget,
      );
      expect(
        find.byKey(const ValueKey('review-day-2026-10-2')),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('review-day-2026-10-1')),
          matching: find.byTooltip('I smoked it'),
        ),
        findsNWidgets(2),
      );
    });

    testWidgets('each element resolves its own cigarette', (tester) async {
      await pump(tester);

      final oct1 = find.byKey(const ValueKey('review-day-2026-10-1'));
      final smokedAt9 = find
          .descendant(of: oct1, matching: find.byTooltip('I smoked it'))
          .first;
      await tester.ensureVisible(smokedAt9);
      await tester.pumpAndSettle();
      await tester.tap(smokedAt9);
      await tester.pumpAndSettle();

      expect(await status('1@9'), CigaretteStatus.smoked);
      expect(await status('1@13'), CigaretteStatus.pendingConfirmation);
      expect(await status('2@10'), CigaretteStatus.pendingConfirmation);
    });

    testWidgets('a day can be resolved at once', (tester) async {
      await pump(tester);

      final oct1 = find.byKey(const ValueKey('review-day-2026-10-1'));
      await tester.tap(
        find.descendant(
          of: oct1,
          matching: find.byTooltip('Mark this day as skipped'),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Confirm'));
      await tester.pumpAndSettle();

      expect(await status('1@9'), CigaretteStatus.skipped);
      expect(await status('1@13'), CigaretteStatus.skipped);
      expect(await status('2@10'), CigaretteStatus.pendingConfirmation);
    });
  });
}

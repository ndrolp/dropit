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
}

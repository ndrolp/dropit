import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/daily_plan.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';
import 'package:dropit/domain/today_snapshot.dart';
import 'package:dropit/features/dashboard/components/daily_plan_progress_card.dart';
import 'package:dropit/features/plan/components/plan_summary_card.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime(2026, 11, 17, 14);

  /// A zero-target Daily plan with a Recovery allowance of 3, 1 smoked.
  final recoveryDay = TodaySnapshot(
    now: now,
    plan: DailyPlanData(
      id: 1,
      date: now,
      status: Status.inProgress,
      targetCigarettes: 0,
      restarted: false,
    ),
    cigarettes: [
      for (var i = 0; i < 3; i++)
        PlannedCigaretteData(
          id: i + 1,
          planId: 1,
          plannedTime: now.add(Duration(hours: i)),
          status: i == 0 ? CigaretteStatus.smoked : CigaretteStatus.scheduled,
        ),
    ],
    unplannedSmokes: const [],
    pendingConfirmations: 0,
    profile: null,
  );

  final smokeFreeDay = TodaySnapshot(
    now: now,
    plan: DailyPlanData(
      id: 1,
      date: now,
      status: Status.inProgress,
      targetCigarettes: 0,
      restarted: false,
    ),
    cigarettes: const [],
    unplannedSmokes: const [],
    pendingConfirmations: 0,
    profile: null,
  );

  Future<void> pump(WidgetTester tester, Widget card) => tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: SingleChildScrollView(child: card)),
    ),
  );

  group('Today', () {
    testWidgets('shows progress through a Recovery allowance, labelled as '
        'such', (tester) async {
      await pump(tester, DailyPlanProgressCard(today: recoveryDay));
      await tester.pumpAndSettle();

      expect(find.text('Recovery allowance'), findsOneWidget);
      expect(find.text("Today's plan is smoke-free"), findsNothing);
      expect(find.text('33%'), findsOneWidget);
    });

    testWidgets('still shows the smoke-free card without an allowance', (
      tester,
    ) async {
      await pump(tester, DailyPlanProgressCard(today: smokeFreeDay));

      expect(find.text("Today's plan is smoke-free"), findsOneWidget);
      expect(find.text('Recovery allowance'), findsNothing);
    });
  });

  testWidgets('Plan labels a Recovery allowance as such', (tester) async {
    await pump(tester, PlanSummaryCard(today: recoveryDay));

    expect(find.text('Recovery allowance'), findsOneWidget);
    expect(find.text("Today's plan progress"), findsNothing);
  });

  testWidgets('Recovery allowance is localized', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('es'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SingleChildScrollView(
            child: PlanSummaryCard(today: recoveryDay),
          ),
        ),
      ),
    );

    expect(find.text('Recovery allowance'), findsNothing);
  });
}

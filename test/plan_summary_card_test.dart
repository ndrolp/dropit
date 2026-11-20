import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/daily_plan.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';
import 'package:dropit/domain/today_snapshot.dart';
import 'package:dropit/features/plan/components/plan_summary_card.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows the same completion as the Today screen: resolved '
      'cigarettes out of the target', (tester) async {
    final now = DateTime(2026, 11, 16, 17, 28);
    final today = TodaySnapshot(
      now: now,
      plan: DailyPlanData(
        id: 1,
        date: now,
        status: Status.inProgress,
        targetCigarettes: 18,
        restarted: false,
      ),
      cigarettes: [
        for (var i = 0; i < 18; i++)
          PlannedCigaretteData(
            id: i + 1,
            planId: 1,
            plannedTime: now,
            status: switch (i) {
              0 => CigaretteStatus.smoked,
              1 => CigaretteStatus.skipped,
              _ => CigaretteStatus.scheduled,
            },
          ),
      ],
      unplannedSmokes: const [],
      pendingConfirmations: 0,
      profile: null,
    );

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('es'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SingleChildScrollView(child: PlanSummaryCard(today: today)),
        ),
      ),
    );

    // 1 smoked + 1 skipped of 18 → 11%, as on Today; it used to say 6%.
    expect(today.progressPercent, 11);
    expect(find.text('11%'), findsOneWidget);
  });

  group('Smoking window warning', () {
    TodaySnapshot snapshot({required int target, required int placed}) {
      final now = DateTime(2026, 11, 16, 9);
      return TodaySnapshot(
        now: now,
        plan: DailyPlanData(
          id: 1,
          date: now,
          status: Status.inProgress,
          targetCigarettes: target,
          restarted: false,
        ),
        cigarettes: [
          for (var i = 0; i < placed; i++)
            PlannedCigaretteData(
              id: i + 1,
              planId: 1,
              plannedTime: now,
              status: CigaretteStatus.scheduled,
            ),
        ],
        unplannedSmokes: const [],
        pendingConfirmations: 0,
        profile: null,
      );
    }

    Future<void> pump(WidgetTester tester, TodaySnapshot today) =>
        tester.pumpWidget(
          MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: SingleChildScrollView(child: PlanSummaryCard(today: today)),
            ),
          ),
        );

    testWidgets('shows when fewer Planned cigarettes were placed than the '
        'target', (tester) async {
      await pump(tester, snapshot(target: 10, placed: 4));

      expect(
        find.text('Your Smoking window is too short for 10 cigarettes'),
        findsOneWidget,
      );
    });

    testWidgets('stays hidden when the whole target was placed', (
      tester,
    ) async {
      await pump(tester, snapshot(target: 4, placed: 4));

      expect(find.textContaining('too short'), findsNothing);
    });
  });
}

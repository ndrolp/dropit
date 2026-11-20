import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/daily_plan.dart';
import 'package:dropit/domain/today_snapshot.dart';
import 'package:dropit/features/plan/components/plan_restart_note.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime(2026, 11, 16, 9);

  TodaySnapshot snapshot({bool suggested = false, int? restartTarget}) =>
      TodaySnapshot(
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
        suggestsPlanRestart: suggested,
        restartTarget: restartTarget,
      );

  Future<void> pump(
    WidgetTester tester,
    TodaySnapshot today, {
    VoidCallback? onRestart,
  }) => tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: PlanRestartNote(today: today, onRestart: onRestart ?? () {}),
      ),
    ),
  );

  testWidgets('suggests a Plan restart and starts one when tapped', (
    tester,
  ) async {
    var restarts = 0;
    await pump(tester, snapshot(suggested: true), onRestart: () => restarts++);

    expect(find.text('Smoking again most days?'), findsOneWidget);
    await tester.tap(find.text('Restart plan'));
    expect(restarts, 1);
  });

  testWidgets('shows tomorrow\'s target once restarted', (tester) async {
    await pump(tester, snapshot(restartTarget: 4));

    expect(
      find.text('Your plan restarts tomorrow at 4 cigarettes a day.'),
      findsOneWidget,
    );
    expect(find.text('Restart plan'), findsNothing);
  });

  testWidgets('shows nothing otherwise', (tester) async {
    await pump(tester, snapshot());

    expect(find.byType(Text), findsNothing);
  });
}

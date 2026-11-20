import 'package:dropit/features/dashboard/components/dashboard_insights_card.dart';
import 'package:dropit/features/dashboard/components/dashboard_savings_card.dart';
import 'package:dropit/features/dashboard/components/daily_plan_progress_card.dart';
import 'package:dropit/features/dashboard/dashboard_insights.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/daily_plan.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';
import 'package:dropit/domain/today_snapshot.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:dropit/domain/trigger.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime(2026, 10, 1, 12);
  final today = TodaySnapshot(
    now: now,
    plan: DailyPlanData(
      id: 1,
      date: now,
      status: Status.inProgress,
      targetCigarettes: 12,
      restarted: false,
    ),
    cigarettes: [
      for (var i = 0; i < 12; i++)
        PlannedCigaretteData(
          id: i + 1,
          planId: 1,
          plannedTime: now,
          status: i < 3
              ? CigaretteStatus.smoked
              : i < 8
              ? CigaretteStatus.skipped
              : CigaretteStatus.scheduled,
        ),
    ],
    unplannedSmokes: [
      SmokingEventData(id: 1, timestamp: now, trigger: '', notes: ''),
    ],
    pendingConfirmations: 0,
    profile: null,
  );

  testWidgets('savings card fits a narrow phone screen', (tester) async {
    tester.view.physicalSize = const Size(320, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('es'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: DashboardSavingsCard(avoided: 128, savings: 57.6),
            ),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
  });

  testWidgets('daily progress card fits a narrow phone screen', (tester) async {
    tester.view.physicalSize = const Size(320, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('es'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: DailyPlanProgressCard(today: today),
            ),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
  });

  testWidgets('insight card fits a narrow phone screen', (tester) async {
    tester.view.physicalSize = const Size(320, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('es'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: DashboardInsightsCard(
                now: DateTime(2026, 10, 1, 10),
                insights: DashboardInsights(
                  pendingTime: DateTime(2026, 10, 1, 9),
                  pendingAdvice: 'Intenta omitirlo y espera 10 minutos.',
                  topUnplannedTrigger: Trigger.social,
                  totalUnplanned: 12,
                  daysUntilTarget: 15,
                ),
              ),
            ),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
  });
}

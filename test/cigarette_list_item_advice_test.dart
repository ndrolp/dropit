import 'package:dropit/core/models/planner_advice.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';
import 'package:dropit/features/plan/components/cigarette_list_item.dart';
import 'package:dropit/features/plan/components/plan_timeline_row.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<void> pumpItem(WidgetTester tester, String? advice) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: CigaretteListItem(
            number: 1,
            plannedTime: DateTime(2026, 11, 17, 10),
            above: RailConnector.none,
            below: RailConnector.none,
            status: CigaretteStatus.scheduled,
            notes: advice,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  final adviceIcon = find.byIcon(Icons.lightbulb_outline_rounded);

  testWidgets('shows Advice that still exists', (tester) async {
    await pumpItem(tester, PlannerAdvice.afterMeal);

    expect(adviceIcon, findsOneWidget);
    expect(find.textContaining('After eating'), findsOneWidget);
  });

  testWidgets('hides the Advice box for a retired Advice key', (tester) async {
    await pumpItem(tester, 'planner.mealBuffer');

    expect(adviceIcon, findsNothing);
  });

  testWidgets('hides the Advice box when there is no Advice', (tester) async {
    await pumpItem(tester, null);

    expect(adviceIcon, findsNothing);
  });
}

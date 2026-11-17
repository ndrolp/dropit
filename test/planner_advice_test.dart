import 'package:dropit/core/models/planner_advice.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final l10n = lookupAppLocalizations(const Locale('en'));

  test('localizes a stored Advice key', () {
    expect(
      PlannerAdvice.localize(l10n, PlannerAdvice.afterMeal),
      l10n.plannerAfterMeal,
    );
  });

  test('retired Advice keys render as nothing', () {
    expect(PlannerAdvice.localize(l10n, 'planner.mealBuffer'), isEmpty);
    expect(PlannerAdvice.localize(l10n, 'planner.beforeMeal'), isEmpty);
  });

  test('legacy multi-Advice notes drop retired keys', () {
    expect(
      PlannerAdvice.localize(
        l10n,
        '${PlannerAdvice.highCraving}\nplanner.mealBuffer',
      ),
      l10n.plannerHighCraving,
    );
  });
}

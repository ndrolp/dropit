import 'package:dropit/app/locale.dart';
import 'package:dropit/features/statistic/components/weekly_review_card.dart';
import 'package:dropit/features/statistic/weekly_review.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:dropit/domain/trigger.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('renders the weekly review in the active locale', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        supportedLocales: supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: const Scaffold(
          body: WeeklyReviewCard(
            review: WeeklyReview(
              reduction: 4,
              smokeFreeStreak: 2,
              hardestTrigger: Trigger.stress,
              hardestHour: 16,
              unlockedAchievements: 3,
              recommendation: WeeklyRecommendation.triggerSupport,
            ),
          ),
        ),
      ),
    );

    expect(find.text('Weekly review'), findsOneWidget);
    expect(find.text('4 fewer cigarettes than your baseline'), findsOneWidget);
    expect(find.text('Revisión semanal'), findsNothing);
  });
}

import 'package:drift/drift.dart' as drift;
import 'package:drift/native.dart';
import 'package:dropit/app/locale.dart';
import 'package:dropit/app/theme.dart';
import 'package:dropit/core/models/daily_plan_taper.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/features/more/more_section_pages.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase database;

  Future<void> pumpGoalsPage(WidgetTester tester) async {
    database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    await database.userProfileDao.insertUserProfile(
      const UserProfileCompanion(cigarettesPerDay: drift.Value(10)),
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(database)],
        child: MaterialApp(
          theme: lightTheme,
          locale: const Locale('en'),
          supportedLocales: supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: const GoalsSettingsPage(),
        ),
      ),
    );
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pumpAndSettle();
  }

  Future<Goal> storedGoal(WidgetTester tester) async => Goal.fromCigarettes(
    (await tester.runAsync(database.userProfileDao.getLastUserProfile))
        ?.goalCigarettes,
  );

  Future<void> tapAndSettle(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pumpAndSettle();
  }

  testWidgets('offers Quit, chosen by default, and Reduce', (tester) async {
    await pumpGoalsPage(tester);

    expect(find.text('Your goal'), findsOneWidget);
    expect(find.text('Quit'), findsOneWidget);
    expect(find.text('Reduce'), findsOneWidget);
    expect(find.textContaining('Reduce to'), findsNothing);
  });

  testWidgets('choosing Reduce and its N saves the Goal right away, and '
      'Quit switches back', (tester) async {
    await pumpGoalsPage(tester);

    await tapAndSettle(tester, find.text('Reduce'));
    expect(find.text('Reduce to 5 a day'), findsOneWidget);
    expect(await storedGoal(tester), const Goal.reduceTo(5));

    await tapAndSettle(tester, find.byTooltip('Fewer'));
    expect(find.text('Reduce to 4 a day'), findsOneWidget);
    expect(await storedGoal(tester), const Goal.reduceTo(4));

    await tapAndSettle(tester, find.text('Quit'));
    expect(await storedGoal(tester), const Goal.quit());
  });

  testWidgets('Reduce never goes below 1 a day', (tester) async {
    await pumpGoalsPage(tester);
    await tapAndSettle(tester, find.text('Reduce'));

    for (var i = 0; i < 6; i++) {
      await tapAndSettle(tester, find.byTooltip('Fewer'));
    }

    expect(find.text('Reduce to 1 a day'), findsOneWidget);
    expect(await storedGoal(tester), const Goal.reduceTo(1));
  });
}

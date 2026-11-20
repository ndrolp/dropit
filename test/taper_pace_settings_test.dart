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

  Future<String?> storedPace(WidgetTester tester) async =>
      (await tester.runAsync(database.userProfileDao.getLastUserProfile))
          ?.taperPace;

  testWidgets('offers the three Taper paces with normal chosen', (
    tester,
  ) async {
    await pumpGoalsPage(tester);

    expect(find.text('Taper pace'), findsOneWidget);
    for (final pace in ['Gentle', 'Normal', 'Fast']) {
      expect(find.text(pace), findsOneWidget);
    }
    expect(
      find.text('Steps down after 3 on-target days in a row'),
      findsOneWidget,
    );
    expect(
      tester
          .widget<RadioGroup<TaperPace>>(find.byType(RadioGroup<TaperPace>))
          .groupValue,
      TaperPace.normal,
    );
  });

  testWidgets('choosing a Taper pace keeps it, also after saving the Goal', (
    tester,
  ) async {
    await pumpGoalsPage(tester);

    await tester.ensureVisible(find.text('Fast'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Fast'));
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pumpAndSettle();
    expect(await storedPace(tester), 'fast');

    await tester.scrollUntilVisible(
      find.text('Save goal'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Save goal'));
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pumpAndSettle();
    expect(await storedPace(tester), 'fast');
  });
}

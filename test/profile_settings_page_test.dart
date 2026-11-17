import 'package:drift/drift.dart' as drift;
import 'package:drift/native.dart';
import 'package:dropit/app/locale.dart';
import 'package:dropit/app/theme.dart';
import 'package:dropit/core/models/smoking_window.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/features/more/more_section_pages.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase database;

  Future<void> pumpPage(WidgetTester tester, SmokingWindow window) async {
    database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    await database.userProfileDao.insertUserProfile(
      UserProfileCompanion.insert(
        cigarettesPerDay: const drift.Value(10),
        pricePerPack: const drift.Value(5),
        cigarettesPerPack: const drift.Value(20),
        firstCigaretteMinute: drift.Value(window.firstMinute),
        lastCigaretteMinute: drift.Value(window.lastMinute),
      ),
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
          home: const ProfileSettingsPage(),
        ),
      ),
    );
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pumpAndSettle();
  }

  testWidgets('shows the Smoking window as first and last cigarette times', (
    tester,
  ) async {
    await pumpPage(
      tester,
      const SmokingWindow(firstMinute: 9 * 60, lastMinute: 21 * 60 + 30),
    );

    expect(find.text('First cigarette'), findsOneWidget);
    expect(find.text('9:00 AM'), findsOneWidget);
    expect(find.text('Last cigarette'), findsOneWidget);
    expect(find.text('9:30 PM'), findsOneWidget);
    expect(find.text('Minutes until the first cigarette'), findsNothing);
  });

  testWidgets('rejects a last cigarette time that is not after the first', (
    tester,
  ) async {
    await pumpPage(
      tester,
      const SmokingWindow(firstMinute: 20 * 60, lastMinute: 4 * 60),
    );

    await tester.scrollUntilVisible(
      find.text('Save changes'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Save changes'));
    await tester.pumpAndSettle();

    expect(
      find.text(
        'The last cigarette must come after the first one on the same day.',
      ),
      findsOneWidget,
    );
  });
}

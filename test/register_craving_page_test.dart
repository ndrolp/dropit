import 'package:drift/native.dart';
import 'package:dropit/app/router_destinations.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/features/craving/register_craving_page.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

void main() {
  testWidgets('fits a narrow phone screen without overflow', (tester) async {
    tester.view.physicalSize = const Size(320, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: RegisterCravingPage(),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
  });

  group('Craving pause', () {
    late AppDatabase database;
    late GoRouter router;

    Future<void> pumpPage(
      WidgetTester tester, {
      bool startWithPause = false,
    }) async {
      database = AppDatabase(NativeDatabase.memory());
      addTearDown(database.close);
      router = GoRouter(
        initialLocation: RegisterCravingPage.location(
          withPause: startWithPause,
        ),
        routes: [
          GoRoute(
            path: Routes.dashboard,
            builder: (_, _) => const Text('dashboard'),
          ),
          GoRoute(
            path: Routes.nestedRegisterCraving,
            builder: (_, state) => RegisterCravingPage.fromUri(state.uri),
          ),
          GoRoute(
            path: Routes.nestedRegisterCigarette,
            builder: (_, _) => const Text('cigarette'),
          ),
        ],
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [databaseProvider.overrideWithValue(database)],
          child: MaterialApp.router(
            routerConfig: router,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    Future<void> chooseTrigger(WidgetTester tester, String label) async {
      await tester.tap(find.text('Select a trigger'));
      await tester.pumpAndSettle();
      await tester.tap(find.text(label).last);
      await tester.pumpAndSettle();
    }

    Future<void> pauseAndAnswer(WidgetTester tester, String answer) async {
      final pause = find.text('Take a craving pause');
      await tester.ensureVisible(pause);
      await tester.tap(pause);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      await tester.tap(find.text('End pause'));
      await tester.pump();
      await tester.tap(find.text(answer));
      await tester.pumpAndSettle();
    }

    testWidgets('records a Resisted Craving and returns', (tester) async {
      await pumpPage(tester);

      await pauseAndAnswer(tester, 'Yes, I resisted');

      final craving =
          (await database.cravingEventsDao.getAllCravingEvents()).single;
      expect(craving.resisted, isTrue);
      expect(find.text('dashboard'), findsOneWidget);
    });

    testWidgets('not Resisted offers one tap to record a prefilled '
        'Smoking event', (tester) async {
      await pumpPage(tester);
      await chooseTrigger(tester, 'Stress');

      await pauseAndAnswer(tester, 'No, I smoked');

      final craving =
          (await database.cravingEventsDao.getAllCravingEvents()).single;
      expect(craving.resisted, isFalse);
      await tester.tap(find.text('Record cigarette'));
      await tester.pumpAndSettle();

      expect(find.text('cigarette'), findsOneWidget);
      final location = router.routerDelegate.currentConfiguration.uri;
      expect(location.path, Routes.nestedRegisterCigarette);
      // The database keeps whole seconds.
      expect(
        DateTime.parse(location.queryParameters['at']!)
            .difference(craving.timestamp)
            .inSeconds,
        0,
      );
      expect(location.queryParameters['trigger'], 'stress');
    });

    testWidgets('not Resisted can skip recording the cigarette', (
      tester,
    ) async {
      await pumpPage(tester);

      await pauseAndAnswer(tester, 'No, I smoked');
      await tester.tap(find.text('Not now'));
      await tester.pumpAndSettle();

      expect(find.text('dashboard'), findsOneWidget);
      expect(await database.smokingEventDao.getAllSmokingEvents(), isEmpty);
    });

    testWidgets('opened from the home-screen widget, starts the pause '
        'straight away', (tester) async {
      // Settling lets the whole pause run out, so it ends on its question.
      await pumpPage(tester, startWithPause: true);

      await tester.tap(find.text('Yes, I resisted'));
      await tester.pumpAndSettle();
      expect(
        (await database.cravingEventsDao.getAllCravingEvents()).single.resisted,
        isTrue,
      );
    });
  });
}

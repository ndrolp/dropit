import 'package:drift/native.dart';
import 'package:dropit/app/locale.dart';
import 'package:dropit/app/theme.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/features/more/components/settings_menu.dart';
import 'package:dropit/features/tour/guided_tour.dart';
import 'package:dropit/features/tour/guided_tour_overlay.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase database;
  late ProviderContainer container;

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    container = ProviderContainer(
      overrides: [databaseProvider.overrideWithValue(database)],
    );
  });

  tearDown(() async {
    container.dispose();
    await database.close();
  });

  GuidedTourController tour() => container.read(guidedTourProvider.notifier);
  int? step() => container.read(guidedTourProvider);

  group('GuidedTourController', () {
    test('starts on the first step for a user who has not seen it', () async {
      await tour().startIfUnseen();

      expect(step(), 0);
    });

    test('steps forward and back within the tour', () async {
      tour().start();
      tour().next();
      tour().next();
      tour().back();

      expect(step(), 1);
    });

    test('finishing after the last step closes it and remembers it', () async {
      tour().start();
      for (var i = 0; i < guidedTourSteps.length; i++) {
        tour().next();
      }
      await pumpEventQueue();

      expect(step(), isNull);
      expect(await database.appSettingsDao.isGuidedTourSeen(), isTrue);
    });

    test('skipping closes it and remembers it', () async {
      tour().start();
      await tour().finish();

      expect(step(), isNull);
      expect(await database.appSettingsDao.isGuidedTourSeen(), isTrue);
    });

    test('does not start again once seen', () async {
      await database.appSettingsDao.saveGuidedTourSeen(true);

      await tour().startIfUnseen();

      expect(step(), isNull);
    });
  });

  Widget app(Widget home) => UncontrolledProviderScope(
    container: container,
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
      home: home,
    ),
  );

  testWidgets('the overlay shows the current step and its controls', (
    tester,
  ) async {
    var nexts = 0;
    var backs = 0;
    var finishes = 0;
    await tester.pumpWidget(
      app(
        GuidedTourOverlay(
          step: 1,
          target: const Rect.fromLTWH(160, 520, 160, 72),
          onNext: () => nexts++,
          onBack: () => backs++,
          onFinish: () => finishes++,
        ),
      ),
    );

    expect(find.text('Your Daily plan'), findsOneWidget);
    expect(find.text('2 of 5'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.tap(find.byTooltip('Previous'));
    await tester.tap(find.text('Skip'));

    expect((nexts, backs, finishes), (1, 1, 1));
  });

  testWidgets('the last step offers to get started instead of Next', (
    tester,
  ) async {
    await tester.pumpWidget(
      app(
        GuidedTourOverlay(
          step: guidedTourSteps.length - 1,
          target: null,
          onNext: () {},
          onBack: () {},
          onFinish: () {},
        ),
      ),
    );

    expect(find.text("Let's go"), findsOneWidget);
    expect(find.text('Next'), findsNothing);
    expect(find.text('Skip'), findsNothing);
  });

  testWidgets('More offers to replay the tour', (tester) async {
    await database.appSettingsDao.saveGuidedTourSeen(true);
    await tester.pumpWidget(app(const Scaffold(body: SettingsMenu())));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('Take the tour'), 200);
    await tester.tap(find.text('Take the tour'));

    expect(step(), 0);
  });
}

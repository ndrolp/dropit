import 'package:drift/native.dart';
import 'package:dropit/app/locale.dart';
import 'package:dropit/app/theme.dart';
import 'package:dropit/core/models/daily_plan_taper.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/domain/smoking_tracker.dart';
import 'package:dropit/features/user_data/components/user_data_recollection_section.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _NoNotifications implements PlanNotifications {
  @override
  Future<void> sync(AppDatabase database) async {}
}

void main() {
  late AppDatabase database;
  late int nextPressed;

  Future<void> pumpSection(WidgetTester tester, {bool use24h = false}) async {
    database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    nextPressed = 0;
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
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(alwaysUse24HourFormat: use24h),
            child: child!,
          ),
          home: Scaffold(
            body: UserDataRecollectionSection(
              onNextPressed: () => nextPressed++,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> fillProfile(WidgetTester tester) async {
    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), '15');
    await tester.enterText(fields.at(1), '6.5');
    await tester.enterText(fields.at(2), '20');
  }

  /// Picks [hour]:[minute] (24h) in the time field labelled [label].
  Future<void> pickTime(
    WidgetTester tester,
    String label,
    int hour,
    int minute,
  ) async {
    await tester.ensureVisible(find.text(label));
    await tester.tap(find.text(label));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.keyboard_outlined));
    await tester.pumpAndSettle();
    final dialogFields = find.descendant(
      of: find.byType(Dialog),
      matching: find.byType(TextField),
    );
    await tester.enterText(dialogFields.at(0), hour.toString());
    await tester.enterText(dialogFields.at(1), minute.toString());
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
  }

  Future<void> tapContinue(WidgetTester tester) async {
    await tester.scrollUntilVisible(
      find.text('Continue'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pumpAndSettle();
  }

  testWidgets('asks for the Smoking window prefilled with the defaults', (
    tester,
  ) async {
    await pumpSection(tester);

    expect(find.text('First cigarette'), findsOneWidget);
    expect(find.text('8:00 AM'), findsOneWidget);
    expect(find.text('Last cigarette'), findsOneWidget);
    expect(find.text('10:30 PM'), findsOneWidget);
  });

  testWidgets('rejects a last cigarette time not after the first', (
    tester,
  ) async {
    await pumpSection(tester, use24h: true);
    await fillProfile(tester);

    await pickTime(tester, 'Last cigarette', 7, 0);
    await tapContinue(tester);

    expect(
      find.text(
        'The last cigarette must come after the first one on the same day.',
      ),
      findsOneWidget,
    );
    expect(nextPressed, 0);
    expect(await database.userProfileDao.getLastUserProfile(), isNull);
  });

  testWidgets('the first Daily plan after onboarding respects the chosen '
      'window', (tester) async {
    await pumpSection(tester, use24h: true);
    await fillProfile(tester);

    await pickTime(tester, 'First cigarette', 10, 0);
    await pickTime(tester, 'Last cigarette', 14, 0);
    await tapContinue(tester);
    expect(nextPressed, 1);

    final today = DateTime.now();
    final tomorrow = DateTime(today.year, today.month, today.day + 1, 6);
    final cigarettes = await tester.runAsync(() async {
      await SmokingTracker(
        database,
        notifications: _NoNotifications(),
        clock: () => tomorrow,
      ).startDay();
      final plan = (await database.dailyPlanDao.getPlanForDay(tomorrow))!;
      return database.plannedCigaretteDao.getForPlanId(plan.id);
    });

    expect(cigarettes, isNotEmpty);
    expect(
      cigarettes!.map((c) => c.plannedTime),
      everyElement(
        predicate<DateTime>(
          (t) =>
              !t.isBefore(tomorrow.copyWith(hour: 10)) &&
              !t.isAfter(tomorrow.copyWith(hour: 14)),
          'between 10:00 and 14:00',
        ),
      ),
    );
  });

  Future<void> tapAndSettle(WidgetTester tester, Finder finder) async {
    await tester.scrollUntilVisible(
      finder,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<Goal> savedGoal(WidgetTester tester) async => Goal.fromCigarettes(
    (await tester.runAsync(database.userProfileDao.getLastUserProfile))!
        .goalCigarettes,
  );

  testWidgets('asks for the Goal, saving Quit by default', (tester) async {
    await pumpSection(tester);
    await fillProfile(tester);

    await tester.scrollUntilVisible(
      find.text('Your goal'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Your goal'), findsOneWidget);
    await tapContinue(tester);

    expect(nextPressed, 1);
    expect(await savedGoal(tester), const Goal.quit());
  });

  testWidgets('saves a chosen Reduce Goal with the profile', (tester) async {
    await pumpSection(tester);
    await fillProfile(tester);

    await tapAndSettle(tester, find.text('Reduce'));
    await tapAndSettle(tester, find.byTooltip('More'));
    await tapContinue(tester);

    expect(nextPressed, 1);
    expect(await savedGoal(tester), const Goal.reduceTo(6));
  });
}

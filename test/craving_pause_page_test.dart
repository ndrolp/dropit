import 'package:dropit/features/craving/craving_pause_page.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  /// Opens a Craving pause from a host page; the returned list receives
  /// what the pause pops with.
  Future<List<bool?>> openPause(WidgetTester tester) async {
    final results = <bool?>[];
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async => results.add(
              await Navigator.of(context).push<bool>(
                MaterialPageRoute(builder: (_) => const CravingPausePage()),
              ),
            ),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    return results;
  }

  testWidgets('shows an Advice tip while breathing', (tester) async {
    await openPause(tester);

    expect(find.text('Breathe in'), findsOneWidget);
    expect(find.textContaining('urge'), findsOneWidget);
    expect(find.text('Did you resist the craving?'), findsNothing);
  });

  testWidgets('asks whether the Craving was Resisted after two minutes', (
    tester,
  ) async {
    final results = await openPause(tester);

    await tester.pump(const Duration(minutes: 2));
    await tester.pump();

    expect(find.text('Did you resist the craving?'), findsOneWidget);
    await tester.tap(find.text('Yes, I resisted'));
    await tester.pumpAndSettle();
    expect(results, [true]);
  });

  testWidgets('leaving early still asks the Resisted question', (tester) async {
    final results = await openPause(tester);

    await tester.tap(find.text('End pause'));
    await tester.pump();

    expect(find.text('Did you resist the craving?'), findsOneWidget);
    await tester.tap(find.text('No, I smoked'));
    await tester.pumpAndSettle();
    expect(results, [false]);
  });
}

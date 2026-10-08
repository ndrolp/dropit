import 'package:dropit/features/dashboard/components/pending_confirmations_card.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('opens the dedicated historical review flow', (tester) async {
    var opened = false;

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('es'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: Scaffold(
          body: PendingConfirmationsCard(
            count: 2,
            onReview: () => opened = true,
          ),
        ),
      ),
    );

    expect(find.text('Revisa días anteriores'), findsOneWidget);
    await tester.tap(find.text('Revisar 2 cigarrillos'));

    expect(opened, isTrue);
  });
}

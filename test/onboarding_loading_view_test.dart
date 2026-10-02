import 'package:dropit/features/onboarding/components/onboarding_loading_view.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('loading view fits a narrow phone screen', (tester) async {
    tester.view.physicalSize = const Size(320, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('es'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: OnboardingLoadingView()),
      ),
    );

    expect(find.text('Preparando tu progreso'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

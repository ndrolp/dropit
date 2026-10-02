import 'package:drift/native.dart';
import 'package:dropit/app/locale.dart';
import 'package:dropit/app/theme.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/features/more/components/settings_menu.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('consolidates More settings and changes theme in appearance', (
    tester,
  ) async {
    final database = AppDatabase(NativeDatabase.memory());
    final container = ProviderContainer(
      overrides: [databaseProvider.overrideWithValue(database)],
    );
    addTearDown(container.dispose);
    addTearDown(database.close);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: lightTheme,
          darkTheme: darkTheme,
          locale: const Locale('es'),
          supportedLocales: supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: const Scaffold(body: SettingsMenu()),
        ),
      ),
    );

    expect(find.text('Mi información'), findsNothing);
    expect(find.text('Recordatorios y notificaciones'), findsOneWidget);
    expect(find.text('Apariencia'), findsOneWidget);

    await tester.tap(find.text('Apariencia'));
    await tester.pumpAndSettle();

    expect(find.text('Modo claro'), findsOneWidget);
    expect(find.text('Modo oscuro'), findsOneWidget);

    await tester.tap(find.text('Modo oscuro'));
    await tester.pump();

    expect(container.read(themeProvider), ThemeMode.dark);
  });
}

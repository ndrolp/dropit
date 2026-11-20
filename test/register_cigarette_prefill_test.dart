import 'package:drift/native.dart';
import 'package:dropit/app/router_destinations.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/features/smoking/register_cigarette_page.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

void main() {
  testWidgets('prefills the time and Trigger from the route', (tester) async {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    final today = DateTime.now();
    final at = DateTime(today.year, today.month, today.day - 1, 21, 30);
    final router = GoRouter(
      initialLocation: Uri(
        path: Routes.nestedRegisterCigarette,
        queryParameters: {'at': at.toIso8601String(), 'trigger': 'stress'},
      ).toString(),
      routes: [
        GoRoute(
          path: Routes.nestedRegisterCigarette,
          builder: (_, state) => RegisterCigarettePage.fromUri(state.uri),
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

    expect(find.textContaining('9:30 PM'), findsOneWidget);
    expect(find.text('Stress'), findsOneWidget);
  });
}

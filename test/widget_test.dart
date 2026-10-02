import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('generated localizations load for English', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: _LocalizedTestView(),
      ),
    );

    expect(find.text('Appearance'), findsOneWidget);
  });
}

class _LocalizedTestView extends StatelessWidget {
  const _LocalizedTestView();

  @override
  Widget build(BuildContext context) {
    return Text(AppLocalizations.of(context)!.appearance);
  }
}

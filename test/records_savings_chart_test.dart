import 'package:dropit/features/statistic/components/records_savings_chart.dart';
import 'package:dropit/features/statistic/records_analytics.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('renders confirmed daily savings', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: RecordsSavingsChart(
            pricePerCigarette: 0.5,
            currencyCode: 'EUR',
            records: [
              DailySmokingRecord(
                date: DateTime(2026, 10, 7),
                planned: 4,
                plannedSmoked: 1,
                unplannedSmoked: 1,
                missed: 3,
                pendingConfirmation: 0,
              ),
            ],
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
  });
}

import 'package:dropit/features/statistic/components/records_daily_chart.dart';
import 'package:dropit/features/statistic/records_analytics.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('fits seven daily comparisons on a narrow phone screen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final date = DateTime(2026, 10, 1);

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: RecordsDailyChart(
            records: [
              for (var day = 0; day < 7; day++)
                DailySmokingRecord(
                  date: date.add(Duration(days: day)),
                  planned: 4,
                  plannedSmoked: 3,
                  unplannedSmoked: 1,
                  missed: 1,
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

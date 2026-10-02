import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/planed_cigarrete.dart';
import 'package:dropit/features/dashboard/components/pending_confirmations_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('offers explicit resolution actions for prior cigarettes', (
    tester,
  ) async {
    PlanedCigarreteData? smoked;
    PlanedCigarreteData? missed;
    final cigarettes = [
      PlanedCigarreteData(
        id: 1,
        planId: 1,
        planedTime: DateTime(2026, 10, 1, 10),
        status: CigarreteStatus.pendingConfirmation,
      ),
      PlanedCigarreteData(
        id: 2,
        planId: 1,
        planedTime: DateTime(2026, 9, 30, 12),
        status: CigarreteStatus.pendingConfirmation,
      ),
    ];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PendingConfirmationsCard(
            cigarettes: cigarettes,
            onSmoked: (cigarette) => smoked = cigarette,
            onMissed: (cigarette) => missed = cigarette,
          ),
        ),
      ),
    );

    expect(find.text('Revisa días anteriores'), findsOneWidget);
    await tester.tap(find.text('Lo fumé').first);
    await tester.tap(find.text('No lo fumé').last);

    expect(smoked?.id, 1);
    expect(missed?.id, 2);
  });
}

import 'package:dropit/features/dashboard/components/pending_confirmations_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('opens the dedicated historical review flow', (tester) async {
    var opened = false;

    await tester.pumpWidget(
      MaterialApp(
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

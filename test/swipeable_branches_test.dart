import 'package:dropit/app/navigation/swipeable_branches.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('swipeTarget', () {
    test('moves to the neighbouring main screen', () {
      expect(swipeTarget(0, forward: true), 1);
      expect(swipeTarget(1, forward: false), 0);
    });

    test('skips the add slot, which is not a screen', () {
      expect(swipeTarget(1, forward: true), 3);
      expect(swipeTarget(3, forward: false), 1);
    });

    test('stops at both ends', () {
      expect(swipeTarget(0, forward: false), isNull);
      expect(swipeTarget(4, forward: true), isNull);
    });

    test('does not swipe away from a registration form', () {
      expect(swipeTarget(2, forward: true), isNull);
      expect(swipeTarget(2, forward: false), isNull);
    });
  });

  group('SwipeableBranches', () {
    late List<int> selected;

    Future<void> pump(WidgetTester tester, int current) async {
      selected = [];
      await tester.pumpWidget(
        MaterialApp(
          home: SwipeableBranches(
            currentIndex: current,
            onSelect: selected.add,
            children: [
              for (final name in ['Home', 'Plan', 'Add', 'Records', 'More'])
                ListView(children: [Text(name), const SizedBox(height: 2000)]),
            ],
          ),
        ),
      );
    }

    testWidgets('a swipe left goes to the next main screen', (tester) async {
      await pump(tester, 1);

      await tester.fling(find.text('Plan'), const Offset(-300, 0), 1000);

      expect(selected, [3]);
    });

    testWidgets('a swipe right goes to the previous main screen', (
      tester,
    ) async {
      await pump(tester, 1);

      await tester.fling(find.text('Plan'), const Offset(300, 0), 1000);

      expect(selected, [0]);
    });

    testWidgets('vertical scrolling and small nudges do not switch', (
      tester,
    ) async {
      await pump(tester, 1);

      await tester.drag(find.text('Plan'), const Offset(-20, 0));
      await tester.fling(find.text('Plan'), const Offset(0, -300), 1000);

      expect(selected, isEmpty);
    });

    testWidgets('shows only the current screen once the slide ends', (
      tester,
    ) async {
      await pump(tester, 0);
      await pump(tester, 1);
      await tester.pumpAndSettle();

      expect(find.text('Plan').hitTestable(), findsOneWidget);
      expect(find.text('Home').hitTestable(), findsNothing);
    });

    testWidgets('keeps each screen alive across switches', (tester) async {
      await pump(tester, 0);
      final home = tester.state(find.byType(Scrollable).first);
      await pump(tester, 1);
      await tester.pumpAndSettle();
      await pump(tester, 0);
      await tester.pumpAndSettle();

      expect(tester.state(find.byType(Scrollable).first), same(home));
    });
  });
}

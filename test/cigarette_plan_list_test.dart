import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/daily_plan.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';
import 'package:dropit/domain/today_snapshot.dart';
import 'package:dropit/features/plan/components/cigarette_plan_list.dart';
import 'package:dropit/features/plan/components/plan_timeline_row.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final day = DateTime(2026, 10, 2);
  final now = day.copyWith(hour: 15, minute: 10);

  /// 20 Planned cigarettes, one per half hour from 06:00; those before
  /// [resolvedBefore] are smoked, the rest Scheduled. Unplanned smokes at
  /// [unplannedAt].
  TodaySnapshot snapshot({
    DateTime? resolvedBefore,
    List<DateTime> unplannedAt = const [],
  }) {
    final cut = resolvedBefore ?? now;
    return TodaySnapshot(
      now: now,
      plan: DailyPlanData(
        id: 1,
        date: day,
        status: Status.inProgress,
        targetCigarettes: 20,
        restarted: false,
      ),
      cigarettes: [
        for (var i = 0; i < 20; i++)
          PlannedCigaretteData(
            id: i + 1,
            planId: 1,
            plannedTime: day.add(Duration(hours: 6, minutes: 30 * i)),
            status: day.add(Duration(hours: 6, minutes: 30 * i)).isBefore(cut)
                ? CigaretteStatus.smoked
                : CigaretteStatus.scheduled,
          ),
      ],
      unplannedSmokes: [
        for (final (i, at) in unplannedAt.indexed)
          SmokingEventData(id: i + 1, timestamp: at, trigger: '', notes: ''),
      ],
      pendingConfirmations: 0,
      profile: null,
    );
  }

  Future<ScrollController> pumpList(
    WidgetTester tester,
    TodaySnapshot today,
  ) async {
    tester.view.physicalSize = const Size(400, 600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final controller = ScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SingleChildScrollView(
            controller: controller,
            child: CigarettePlanList(today: today, onAction: (_, _) async {}),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return controller;
  }

  bool onScreen(WidgetTester tester, String label) {
    final rect = tester.getRect(find.text(label).first);
    return rect.top >= 0 && rect.bottom <= 600;
  }

  testWidgets('scrolls to the Next cigarette, not an Unplanned smoke next to '
      'it', (tester) async {
    // 15:00 is cigarette 19 (index 18) and the Next cigarette at 15:10.
    final today = snapshot(
      resolvedBefore: day.copyWith(hour: 15),
      unplannedAt: [day.copyWith(hour: 15, minute: 9)],
    );
    expect(today.nextCigarette!.id, 19);

    final controller = await pumpList(tester, today);

    expect(controller.offset, greaterThan(0));
    expect(onScreen(tester, 'Cigarette 19'), isTrue);
  });

  testWidgets('falls back to the last entry when nothing is Scheduled', (
    tester,
  ) async {
    await pumpList(
      tester,
      snapshot(resolvedBefore: day.add(const Duration(days: 1))),
    );

    // Every row is smoked (labelled "smoked"), so find #20 by its time.
    expect(onScreen(tester, '15:30'), isTrue);
  });

  testWidgets('an update that keeps the Next cigarette does not scroll', (
    tester,
  ) async {
    final first = snapshot(resolvedBefore: day.copyWith(hour: 15));
    final controller = await pumpList(tester, first);
    controller.jumpTo(0);
    await tester.pump();

    // Same Next cigarette, one more Unplanned smoke in the morning.
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SingleChildScrollView(
            controller: controller,
            child: CigarettePlanList(
              today: snapshot(
                resolvedBefore: day.copyWith(hour: 15),
                unplannedAt: [day.copyWith(hour: 7, minute: 10)],
              ),
              onAction: (_, _) async {},
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(controller.offset, 0);
  });

  testWidgets('the rail joins every row and ends at the first and last dots', (
    tester,
  ) async {
    // Smoked before 15:00, Scheduled after, with an Unplanned smoke between.
    await pumpList(
      tester,
      snapshot(
        resolvedBefore: day.copyWith(hour: 15),
        unplannedAt: [day.copyWith(hour: 15, minute: 9)],
      ),
    );

    final rows = tester
        .widgetList<PlanTimelineRow>(
          find.byType(PlanTimelineRow, skipOffstage: false),
        )
        .toList();
    expect(rows, hasLength(21));

    expect(rows.first.above, RailConnector.none);
    expect(rows.first.below, isNot(RailConnector.none));
    expect(rows.last.above, isNot(RailConnector.none));
    expect(rows.last.below, RailConnector.none);

    // Each row's bottom stretch matches the next row's top stretch, so the
    // line never breaks or changes style at a row boundary.
    for (var i = 0; i < rows.length - 1; i++) {
      expect(rows[i].below, rows[i + 1].above, reason: 'rows $i and ${i + 1}');
    }

    // Solid up to the Unplanned smoke, dashed into Scheduled cigarettes.
    final unplanned = rows.indexWhere((r) => r.time == '15:09');
    expect(rows[unplanned].above, RailConnector.past);
    expect(rows[unplanned].below, RailConnector.upcoming);
  });
}

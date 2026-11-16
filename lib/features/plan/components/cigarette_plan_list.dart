import 'package:dropit/database/database.dart';
import 'package:dropit/domain/today_snapshot.dart';
import 'package:dropit/features/plan/plan_edit_action.dart';
import 'package:dropit/features/plan/components/cigarette_list_item.dart';
import 'package:dropit/features/plan/components/plan_timeline_entry.dart';
import 'package:dropit/features/plan/components/plan_timeline_row.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:dropit/domain/trigger.dart';
import 'package:flutter/material.dart';

/// Today's timeline: Planned cigarettes and Unplanned smokes in time
/// order. Scrolls to the Next cigarette (or the last entry when none is
/// left) on first data and whenever the Next cigarette changes.
class CigarettePlanList extends StatefulWidget {
  const CigarettePlanList({
    super.key,
    required this.today,
    required this.onAction,
  });

  /// Null while loading.
  final TodaySnapshot? today;
  final Future<void> Function(
    PlannedCigaretteData cigarette,
    PlanEditResult action,
  )
  onAction;

  @override
  State<CigarettePlanList> createState() => _CigarettePlanListState();
}

class _CigarettePlanListState extends State<CigarettePlanList> {
  /// Stable per entry (not per position), so rebuilds keep each row's state
  /// and the scroll target survives entries moving.
  final _keys = <Object, GlobalKey>{};
  Object? _scrolledTo;

  GlobalKey _keyFor(PlanTimelineEntry entry) =>
      _keys.putIfAbsent(_identity(entry), GlobalKey.new);

  static Object _identity(PlanTimelineEntry entry) => switch (entry) {
    PlannedCigaretteTimelineEntry(:final cigarette) => (
      'planned',
      cigarette.id,
    ),
    UnplannedSmokingTimelineEntry(:final event) => ('unplanned', event.id),
  };

  /// The entry the list centres on: the Next cigarette, else the last one.
  static PlanTimelineEntry? scrollTarget(
    List<PlanTimelineEntry> entries,
    TodaySnapshot today,
  ) {
    final next = today.nextCigarette;
    if (next == null) return entries.lastOrNull;
    return entries.firstWhere(
      (e) => e is PlannedCigaretteTimelineEntry && e.cigarette.id == next.id,
    );
  }

  void _scrollIfTargetChanged(List<PlanTimelineEntry> entries) {
    final today = widget.today;
    if (today == null) return;
    final target = scrollTarget(entries, today);
    final identity = target == null ? null : _identity(target);
    if (identity == null || identity == _scrolledTo) return;
    _scrolledTo = identity;
    final key = _keyFor(target!);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final targetContext = key.currentContext;
      if (!mounted || targetContext == null) return;
      Scrollable.ensureVisible(
        targetContext,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
        alignment: 0.5,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final today = widget.today;
    if (today == null) {
      return const _PlanLoadingPlaceholder();
    }

    final entries = buildPlanTimelineEntries(
      cigarettes: today.cigarettes,
      unplannedEvents: today.unplannedSmokes,
    );
    if (entries.isEmpty) {
      return Padding(
        padding: EdgeInsets.all(20),
        child: Center(child: _SmokeFreePlan()),
      );
    }
    _scrollIfTargetChanged(entries);

    final nextId = today.nextCigarette?.id;

    return Column(
      children: List.generate(entries.length, (index) {
        final entry = entries[index];
        final above = index == 0 ? RailConnector.none : railInto(entry);
        final below = index == entries.length - 1
            ? RailConnector.none
            : railInto(entries[index + 1]);

        return KeyedSubtree(
          key: _keyFor(entry),
          child: _EntranceFade(
            index: index,
            child: switch (entry) {
              PlannedCigaretteTimelineEntry(:final cigarette, :final number) =>
                CigaretteListItem(
                  number: number,
                  plannedTime: cigarette.plannedTime,
                  actualTime: cigarette.actualTime,
                  status: cigarette.status,
                  notes: cigarette.notes,
                  above: above,
                  below: below,
                  isNext: cigarette.id == nextId,
                  onAction: (action) {
                    widget.onAction(cigarette, action);
                  },
                ),
              UnplannedSmokingTimelineEntry(:final event) =>
                UnplannedSmokingEventListItem(
                  smokedAt: event.timestamp,
                  trigger: event.triggerKind,
                  notes: event.notes,
                  above: above,
                  below: below,
                ),
            },
          ),
        );
      }),
    );
  }
}

/// The rail leading into [entry] on the plan timeline: dashed while it is
/// still Scheduled, solid once it is behind the user.
RailConnector railInto(PlanTimelineEntry entry) => switch (entry) {
  PlannedCigaretteTimelineEntry(:final cigarette)
      when cigarette.status == CigaretteStatus.scheduled =>
    RailConnector.upcoming,
  _ => RailConnector.past,
};

/// Fades and lifts a row in once, when it first appears; staggered by
/// position so the timeline settles from the top.
class _EntranceFade extends StatelessWidget {
  const _EntranceFade({required this.index, required this.child});

  final int index;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.of(context).disableAnimations) return child;
    final delay = (index * 40).clamp(0, 400);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 280 + delay),
      curve: Interval(delay / (280 + delay), 1, curve: Curves.easeOutCubic),
      builder: (context, t, child) => Opacity(
        opacity: t,
        child: Transform.translate(
          offset: Offset(0, 12 * (1 - t)),
          child: child,
        ),
      ),
      child: child,
    );
  }
}

class _PlanLoadingPlaceholder extends StatelessWidget {
  const _PlanLoadingPlaceholder();

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.surfaceContainerHighest;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        children: List.generate(
          4,
          (index) => Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const SizedBox(width: double.infinity, height: 72),
            ),
          ),
        ),
      ),
    );
  }
}

class _SmokeFreePlan extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: colorScheme.primaryContainer,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.emoji_events_outlined,
            color: colorScheme.onPrimaryContainer,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          l10n.smokeFreePlanTitle,
          style: Theme.of(context).textTheme.titleLarge,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          l10n.smokeFreePlanDescription,
          style: Theme.of(context).textTheme.bodyMedium,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 20),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            _SupportAction(
              icon: Icons.water_drop_outlined,
              label: l10n.smokeFreeHydrate,
            ),
            _SupportAction(
              icon: Icons.air_outlined,
              label: l10n.smokeFreeBreathe,
            ),
            _SupportAction(
              icon: Icons.directions_walk_outlined,
              label: l10n.smokeFreeWalk,
            ),
          ],
        ),
      ],
    );
  }
}

class _SupportAction extends StatelessWidget {
  const _SupportAction({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Chip(avatar: Icon(icon, size: 18), label: Text(label));
  }
}

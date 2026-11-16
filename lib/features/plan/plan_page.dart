import 'package:dropit/app/route_activation.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/features/plan/components/cigarette_plan_list.dart';
import 'package:dropit/features/plan/components/plan_timeline_entry.dart';
import 'package:dropit/features/plan/components/plan_summary_card.dart';
import 'package:dropit/features/plan/plan_edit_action.dart';
import 'package:dropit/domain/smoking_tracker.dart';
import 'package:dropit/domain/smoking_tracker_provider.dart';
import 'package:dropit/domain/clock.dart';
import 'package:dropit/domain/today_snapshot.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PlanPage extends ConsumerStatefulWidget {
  const PlanPage({super.key});

  @override
  ConsumerState<PlanPage> createState() => _PlanPageState();
}

class _PlanPageState extends ConsumerState<PlanPage> {
  final ScrollController _scrollController = ScrollController();

  TodaySnapshot? _today;
  List<GlobalKey> _itemKeys = [];
  int? _nearestIndex;

  bool _loading = true;
  bool _reloading = false;
  bool _regenerating = false;

  @override
  void initState() {
    super.initState();
    ref.listenManual(routeActivationProvider, (_, activation) {
      if (activation?.branchIndex == 1) {
        _load();
      }
    });
    _load();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  int? _getNearestCigaretteIndex(
    List<PlanTimelineEntry> entries,
    DateTime now,
  ) {
    if (entries.isEmpty) {
      return null;
    }
    var nearestIndex = 0;
    var nearestDifference = entries[0].time.difference(now).abs();
    for (var i = 1; i < entries.length; i++) {
      final difference = entries[i].time.difference(now).abs();
      if (difference < nearestDifference) {
        nearestDifference = difference;
        nearestIndex = i;
      }
    }
    return nearestIndex;
  }

  void _scrollToNearestCigarette() {
    final index = _nearestIndex;
    if (index == null || index < 0 || index >= _itemKeys.length) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      final targetContext = _itemKeys[index].currentContext;
      if (targetContext == null) {
        return;
      }
      Scrollable.ensureVisible(
        targetContext,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
        alignment: 0.5,
      );
    });
  }

  Future<void> _load() async {
    if (_reloading) {
      return;
    }
    _reloading = true;
    try {
      final now = ref.read(clockProvider)();
      await ref.read(smokingTrackerProvider).startDay();
      final today = await loadTodaySnapshot(ref.read(databaseProvider), now);
      final entries = buildPlanTimelineEntries(
        cigarettes: today.cigarettes,
        unplannedEvents: today.unplannedSmokes,
      );
      if (!mounted) {
        return;
      }
      setState(() {
        _today = today;
        _nearestIndex = _getNearestCigaretteIndex(entries, now);
        _itemKeys = List.generate(entries.length, (_) => GlobalKey());
        _loading = false;
      });
      _scrollToNearestCigarette();
    } catch (error, stackTrace) {
      debugPrint('Error loading plan: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (mounted) {
        setState(() => _loading = false);
      }
    } finally {
      _reloading = false;
    }
  }

  Future<void> _handleCigaretteAction(
    PlannedCigaretteData cigarette,
    PlanEditResult result,
  ) async {
    final resolution = switch (result.action) {
      PlanEditAction.smoked => Smoked(reason: result.reason),
      PlanEditAction.skipped => Skipped(reason: result.reason),
      PlanEditAction.delay15 => Delayed(15, reason: result.reason),
      PlanEditAction.delay30 => Delayed(30, reason: result.reason),
      PlanEditAction.chooseTime => Rescheduled(
        result.plannedTime!,
        reason: result.reason,
      ),
    };
    try {
      await ref.read(smokingTrackerProvider).resolve(cigarette.id, resolution);
    } on ResolutionRejected catch (rejected) {
      // The row changed elsewhere (e.g. a notification); the refresh shows it.
      debugPrint('$rejected');
    }
    await _load();
  }

  Future<void> _regeneratePlan() async {
    if (_regenerating) {
      return;
    }

    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.regeneratePlan),
        content: Text(l10n.regeneratePlanDescription),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.regeneratePlan),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) {
      return;
    }

    setState(() => _regenerating = true);
    try {
      await ref.read(smokingTrackerProvider).regenerateToday();
      await _load();
    } catch (error, stackTrace) {
      debugPrint('Error regenerating plan: $error');
      debugPrintStack(stackTrace: stackTrace);
    } finally {
      if (mounted) {
        setState(() => _regenerating = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    l10n.dayPlan,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ),
              ),
              IconButton(
                onPressed: _regenerating ? null : _regeneratePlan,
                tooltip: l10n.regeneratePlan,
                icon: _regenerating
                    ? const SizedBox.square(
                        dimension: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.refresh_rounded),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            l10n.planPageDescription,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 20),
          PlanSummaryCard(today: _today),
          const SizedBox(height: 24),
          Expanded(
            child: RefreshIndicator(
              onRefresh: _load,
              child: SingleChildScrollView(
                controller: _scrollController,
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Semantics(
                      header: true,
                      child: Text(
                        l10n.planTimeline,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.planTimelineDescription,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 16),
                    CigarettePlanList(
                      cigarettes: _today?.cigarettes ?? const [],
                      unplannedEvents: _today?.unplannedSmokes ?? const [],
                      loading: _loading,
                      itemKeys: _itemKeys,
                      onAction: _handleCigaretteAction,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

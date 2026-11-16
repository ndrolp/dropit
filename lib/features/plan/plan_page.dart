import 'package:dropit/app/route_activation.dart';
import 'package:dropit/core/models/plan_manager.dart';
import 'package:dropit/core/models/current_smokes.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/features/plan/components/cigarette_plan_list.dart';
import 'package:dropit/features/plan/components/plan_timeline_entry.dart';
import 'package:dropit/features/plan/components/plan_summary_card.dart';
import 'package:dropit/features/plan/plan_edit_action.dart';
import 'package:dropit/domain/smoking_tracker.dart';
import 'package:dropit/domain/smoking_tracker_provider.dart';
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

  List<PlannedCigaretteData> _plannedCigarettes = [];
  List<SmokingEventData> _unplannedSmokingEvents = [];

  List<GlobalKey> _itemKeys = [];

  CurrentSmokes? _currentSmokes;

  bool _loading = true;
  bool _loadingPlan = false;
  bool _regenerating = false;

  int? _nearestIndex;

  @override
  void initState() {
    super.initState();
    ref.listenManual(routeActivationProvider, (_, activation) {
      if (activation?.branchIndex == 1) {
        _refreshPlan();
      }
    });
    _loadPlan();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  CurrentSmokes _getCurrentSmokes() {
    final db = ref.read(databaseProvider);

    return CurrentSmokes(
      totalSmokes: 0,
      smoked: 0,
      missed: 0,
      extras: 0,
      db: db,
    );
  }

  Future<List<PlannedCigaretteData>> _getPlannedCigarettes(
    AppDatabase db,
  ) async {
    await db.plannedCigaretteDao
        .markPreviousDaysPlannedCigarettesForConfirmation(DateTime.now());
    var plan = await db.dailyPlanDao.getTodayPlan();

    if (plan == null) {
      final manager = PlanManager(db);

      await manager.createPlanCigarettes();

      plan = await db.dailyPlanDao.getTodayPlan();
    }

    if (plan == null) {
      return [];
    }

    debugPrint('Plan: $plan');

    return db.plannedCigaretteDao.getForPlanId(plan.id);
  }

  Future<List<SmokingEventData>> _getUnplannedSmokingEvents(AppDatabase db) {
    return db.smokingEventDao.getUnplannedEventsForDate(DateTime.now());
  }

  int? _getNearestCigaretteIndex(List<PlanTimelineEntry> entries) {
    if (entries.isEmpty) {
      return null;
    }

    final now = DateTime.now();

    int nearestIndex = 0;

    Duration nearestDifference = entries[0].time.difference(now).abs();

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

    if (index == null) {
      return;
    }

    if (index < 0 || index >= _itemKeys.length) {
      return;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }

      final targetContext = _itemKeys[index].currentContext;

      if (targetContext == null) {
        debugPrint('Could not find context for cigarette $index');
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

  Future<void> _loadPlan() async {
    if (_loadingPlan) {
      return;
    }
    _loadingPlan = true;
    final db = ref.read(databaseProvider);

    try {
      final cigarettes = await _getPlannedCigarettes(db);
      final unplannedEvents = await _getUnplannedSmokingEvents(db);
      final entries = buildPlanTimelineEntries(
        cigarettes: cigarettes,
        unplannedEvents: unplannedEvents,
      );

      final currentSmokes = _getCurrentSmokes();

      await currentSmokes.getPieChartData();

      if (!mounted) {
        return;
      }

      final nearestIndex = _getNearestCigaretteIndex(entries);

      setState(() {
        _plannedCigarettes = cigarettes;
        _unplannedSmokingEvents = unplannedEvents;
        _currentSmokes = currentSmokes;
        _nearestIndex = nearestIndex;

        _itemKeys = List.generate(entries.length, (_) => GlobalKey());

        _loading = false;
      });

      _scrollToNearestCigarette();
    } catch (e, stackTrace) {
      debugPrint('Error loading plan: $e');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) {
        return;
      }

      setState(() {
        _loading = false;
      });
    } finally {
      _loadingPlan = false;
    }
  }

  Future<void> _refreshPlan() async {
    if (_loadingPlan) {
      return;
    }
    _loadingPlan = true;
    debugPrint('REFRESH START');

    final db = ref.read(databaseProvider);

    try {
      final cigarettes = await _getPlannedCigarettes(db);
      final unplannedEvents = await _getUnplannedSmokingEvents(db);
      final entries = buildPlanTimelineEntries(
        cigarettes: cigarettes,
        unplannedEvents: unplannedEvents,
      );

      final currentSmokes = _getCurrentSmokes();

      await currentSmokes.getPieChartData();

      if (!mounted) {
        return;
      }

      final nearestIndex = _getNearestCigaretteIndex(entries);

      setState(() {
        _plannedCigarettes = cigarettes;
        _unplannedSmokingEvents = unplannedEvents;
        _currentSmokes = currentSmokes;
        _nearestIndex = nearestIndex;

        _itemKeys = List.generate(entries.length, (_) => GlobalKey());
      });

      debugPrint('REFRESHED: ${cigarettes.length} cigarettes');

      // Wait for the refreshed list to actually be built.
      _scrollToNearestCigarette();
    } catch (e, stackTrace) {
      debugPrint('Error refreshing plan: $e');
      debugPrintStack(stackTrace: stackTrace);
    }

    debugPrint('REFRESH END');
    _loadingPlan = false;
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
    await _refreshPlan();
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
      await PlanManager(ref.read(databaseProvider))
          .regeneratePendingCigarettes();
      await _refreshPlan();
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
          PlanSummaryCard(currentSmokes: _currentSmokes),
          const SizedBox(height: 24),
          Expanded(
            child: RefreshIndicator(
              onRefresh: _refreshPlan,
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
                      cigarettes: _plannedCigarettes,
                      unplannedEvents: _unplannedSmokingEvents,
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

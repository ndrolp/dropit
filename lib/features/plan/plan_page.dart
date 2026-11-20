import 'package:dropit/database/database.dart';
import 'package:dropit/features/plan/components/cigarette_plan_list.dart';
import 'package:dropit/features/plan/components/plan_restart_note.dart';
import 'package:dropit/features/plan/components/plan_summary_card.dart';
import 'package:dropit/features/plan/plan_edit_action.dart';
import 'package:dropit/domain/smoking_tracker.dart';
import 'package:dropit/domain/smoking_tracker_provider.dart';
import 'package:dropit/domain/live_providers.dart';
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

  bool _regenerating = false;
  bool _restarting = false;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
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
    } catch (error, stackTrace) {
      debugPrint('Error regenerating plan: $error');
      debugPrintStack(stackTrace: stackTrace);
    } finally {
      if (mounted) {
        setState(() => _regenerating = false);
      }
    }
  }

  /// Starts a Plan restart after the user confirms tomorrow's new target.
  Future<void> _restartPlan() async {
    if (_restarting) return;
    final tracker = ref.read(smokingTrackerProvider);
    final target = await tracker.planRestartPreview();
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.planRestart),
        content: Text(l10n.planRestartDialogDescription(target)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.planRestart),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() => _restarting = true);
    try {
      await tracker.restartPlan();
    } catch (error, stackTrace) {
      debugPrint('Error restarting plan: $error');
      debugPrintStack(stackTrace: stackTrace);
    } finally {
      if (mounted) setState(() => _restarting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final snapshot = ref.watch(todaySnapshotProvider);
    if (snapshot.error case final error?) {
      debugPrint('Error loading plan: $error');
    }
    final today = snapshot.value;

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
                onPressed: _restarting ? null : _restartPlan,
                tooltip: l10n.planRestart,
                icon: const Icon(Icons.restart_alt_rounded),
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
          PlanSummaryCard(today: today),
          if (today != null &&
              (today.suggestsPlanRestart || today.restartTarget != null)) ...[
            const SizedBox(height: 12),
            PlanRestartNote(today: today, onRestart: _restartPlan),
          ],
          const SizedBox(height: 12),
          Expanded(
            child: ShaderMask(
              // Soften the edge where the timeline scrolls under the summary.
              shaderCallback: (bounds) => const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.black],
                stops: [0, 0.05],
              ).createShader(bounds),
              blendMode: BlendMode.dstIn,
              child: RefreshIndicator(
                onRefresh: () => ref.refresh(todaySnapshotProvider.future),
                child: SingleChildScrollView(
                  controller: _scrollController,
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.only(top: 12),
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
                        today: today,
                        onAction: _handleCigaretteAction,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

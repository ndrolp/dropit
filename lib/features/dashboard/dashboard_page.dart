import 'package:dropit/app/router_destinations.dart';
import 'package:dropit/core/components/page_loading_placeholder.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/domain/clock.dart';
import 'package:dropit/domain/progress_ledger.dart';
import 'package:dropit/domain/smoking_tracker_provider.dart';
import 'package:dropit/domain/today_snapshot.dart';
import 'package:dropit/domain/watch_database.dart';
import 'package:dropit/features/dashboard/components/dashboard_savings_card.dart';
import 'package:dropit/features/dashboard/components/dashboard_insights_card.dart';
import 'package:dropit/features/dashboard/components/daily_plan_progress_card.dart';
import 'package:dropit/features/dashboard/components/days_at_goal_card.dart';
import 'package:dropit/features/dashboard/components/pending_confirmations_card.dart';
import 'package:dropit/features/dashboard/components/health_progress_card.dart';
import 'package:dropit/features/dashboard/health_progress.dart';
import 'package:dropit/features/dashboard/dashboard_insights.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Everything the Today screen shows, read at one instant.
typedef DashboardData = ({
  TodaySnapshot today,
  ProgressLedger ledger,
  DashboardInsights insights,
  HealthProgress healthProgress,
});

/// Opens the day, then rebuilds the Today screen after every write.
final dashboardDataProvider = StreamProvider<DashboardData>((ref) async* {
  final db = ref.watch(databaseProvider);
  await ref.read(smokingTrackerProvider).startDay();
  yield* watchDatabase(db, () async {
    final now = ref.read(clockProvider)();
    final today = await loadTodaySnapshot(db, now);
    final ledger = await loadProgressLedger(db, now);
    return (
      today: today,
      ledger: ledger,
      insights: buildDashboardInsights(
        now: now,
        todayCigarettes: today.cigarettes,
        allSmokingEvents: await db.smokingEventDao.getAllSmokingEvents(),
        targetDate: today.profile?.targetDate,
      ),
      healthProgress: buildHealthProgress(
        now: now,
        smokeFreeSince: ledger.smokeFreeSince,
      ),
    );
  });
});

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return switch (ref.watch(dashboardDataProvider)) {
      AsyncValue(:final value?) => _content(context, ref, l10n, value),
      AsyncValue(:final error?) => _error(l10n, error),
      _ => const PageLoadingPlaceholder(),
    };
  }

  Widget _error(AppLocalizations l10n, Object error) {
    debugPrint('Error loading dashboard: $error');
    return Center(child: Text(l10n.todaySummaryError));
  }

  Widget _content(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    DashboardData data,
  ) {
    final (:today, :ledger, :insights, :healthProgress) = data;
    return RefreshIndicator(
      onRefresh: () => ref.refresh(dashboardDataProvider.future),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
        children: [
          Text(l10n.today, style: Theme.of(context).textTheme.displayMedium),
          const SizedBox(height: 4),
          Text(
            l10n.todaySubtitle,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 20),
          // Needs the user's action, so it leads the screen.
          if (today.pendingConfirmations > 0) ...[
            PendingConfirmationsCard(
              count: today.pendingConfirmations,
              onReview: () => context.go(Routes.nestedPendingConfirmations),
            ),
            const SizedBox(height: 12),
          ],
          DashboardSavingsCard(
            avoided: ledger.avoided(),
            savings: ledger.savings(),
            currencyCode: today.currencyCode,
          ),
          const SizedBox(height: 12),
          // Health milestones need a zero target, so a Reduce Goal shows
          // its Days at Goal instead.
          if (ledger.goal.isQuit)
            HealthProgressCard(progress: healthProgress)
          else
            DaysAtGoalCard(goal: ledger.goal, days: ledger.daysAtGoal),
          const SizedBox(height: 12),
          HealthInspirationCard(
            daysSmokeFree: healthProgress.daysSmokeFree,
            avoided: ledger.avoided(),
          ),
          const SizedBox(height: 12),
          DailyPlanProgressCard(today: today),
          const SizedBox(height: 12),
          DashboardInsightsCard(insights: insights, now: today.now),
        ],
      ),
    );
  }
}

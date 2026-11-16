import 'package:dropit/app/router_destinations.dart';
import 'package:dropit/app/route_activation.dart';
import 'package:dropit/core/components/page_loading_placeholder.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/domain/clock.dart';
import 'package:dropit/domain/smoking_tracker_provider.dart';
import 'package:dropit/domain/today_snapshot.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';
import 'package:dropit/features/dashboard/components/dashboard_savings_card.dart';
import 'package:dropit/features/dashboard/components/dashboard_insights_card.dart';
import 'package:dropit/features/dashboard/components/daily_plan_progress_card.dart';
import 'package:dropit/features/dashboard/components/pending_confirmations_card.dart';
import 'package:dropit/features/dashboard/components/health_progress_card.dart';
import 'package:dropit/features/dashboard/health_progress.dart';
import 'package:dropit/features/dashboard/dashboard_insights.dart';
import 'package:dropit/features/dashboard/dashboard_metrics.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class DashboardPage extends ConsumerStatefulWidget {
  const DashboardPage({super.key});

  @override
  ConsumerState<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends ConsumerState<DashboardPage> {
  DashboardMetrics? _metrics;
  DashboardInsights? _insights;
  HealthProgress? _healthProgress;
  DateTime? _now;
  int _pendingConfirmations = 0;
  String _currencyCode = 'EUR';
  bool _loading = true;
  bool _loadingDashboard = false;

  @override
  void initState() {
    super.initState();
    ref.listenManual(routeActivationProvider, (_, activation) {
      if (activation?.branchIndex == 0) {
        _loadDashboard();
      }
    });
    _loadDashboard();
  }

  Future<void> _loadDashboard() async {
    if (_loadingDashboard) {
      return;
    }
    _loadingDashboard = true;
    final database = ref.read(databaseProvider);
    try {
      final now = ref.read(clockProvider)();
      await ref.read(smokingTrackerProvider).startDay();
      final today = await loadTodaySnapshot(database, now);
      // All-time history: moves into the Progress ledger (#4).
      final allPlannedCigarettes = await database.plannedCigaretteDao
          .getAllPlannedCigarettes();
      final allSmokingEvents = await database.smokingEventDao
          .getAllSmokingEvents();
      final allPlans = await database.dailyPlanDao.getAllDailyPlans();
      final metrics = DashboardMetrics(
        planned: today.target,
        smoked: today.smoked,
        missed: today.skipped,
        unplanned: today.unplanned,
        pricePerCigarette: today.pricePerCigarette,
        cumulativeMissed: allPlannedCigarettes
            .where((cigarette) => cigarette.status == CigaretteStatus.skipped)
            .length,
        cumulativeUnplanned: allSmokingEvents
            .where((event) => !event.planned)
            .length,
      );
      final insights = buildDashboardInsights(
        now: now,
        todayCigarettes: today.cigarettes,
        allSmokingEvents: allSmokingEvents,
        targetDate: today.profile?.targetDate,
      );
      final healthProgress = buildHealthProgress(
        now: now,
        targetDate: today.profile?.targetDate,
        smokeFreePlanDates: allPlans
            .where((dailyPlan) => dailyPlan.targetCigarettes == 0)
            .map((dailyPlan) => dailyPlan.date),
      );

      if (!mounted) {
        return;
      }
      setState(() {
        _metrics = metrics;
        _insights = insights;
        _healthProgress = healthProgress;
        _now = now;
        _pendingConfirmations = today.pendingConfirmations;
        _currencyCode = today.currencyCode;
        _loading = false;
      });
    } on Exception catch (error, stackTrace) {
      debugPrint('Error loading dashboard: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
    } finally {
      _loadingDashboard = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final metrics = _metrics;
    final insights = _insights;
    final healthProgress = _healthProgress;
    if (_loading) {
      return const PageLoadingPlaceholder();
    }
    if (metrics == null || insights == null || healthProgress == null) {
      return Center(child: Text(l10n.todaySummaryError));
    }

    return RefreshIndicator(
      onRefresh: _loadDashboard,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
        children: [
          Text(
            l10n.today,
            style: Theme.of(context).textTheme.displaySmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.todaySubtitle,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 20),
          DashboardSavingsCard(metrics: metrics, currencyCode: _currencyCode),
          const SizedBox(height: 12),
          HealthProgressCard(progress: healthProgress),
          const SizedBox(height: 12),
          HealthInspirationCard(
            daysSmokeFree: healthProgress.daysSmokeFree,
            netSkipped: metrics.netSkipped,
          ),
          const SizedBox(height: 12),
          if (_pendingConfirmations > 0) ...[
            PendingConfirmationsCard(
              count: _pendingConfirmations,
              onReview: () => context.go(Routes.nestedPendingConfirmations),
            ),
            const SizedBox(height: 16),
          ],
          DailyPlanProgressCard(metrics: metrics),
          const SizedBox(height: 12),
          DashboardInsightsCard(insights: insights, now: _now!),
        ],
      ),
    );
  }
}

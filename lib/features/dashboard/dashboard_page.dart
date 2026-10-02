import 'package:dropit/core/models/plan_manager.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/planed_cigarrete.dart';
import 'package:dropit/features/dashboard/components/dashboard_savings_card.dart';
import 'package:dropit/features/dashboard/components/dashboard_insights_card.dart';
import 'package:dropit/features/dashboard/components/daily_plan_progress_card.dart';
import 'package:dropit/features/dashboard/components/pending_confirmations_card.dart';
import 'package:dropit/features/dashboard/dashboard_insights.dart';
import 'package:dropit/features/dashboard/dashboard_metrics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DashboardPage extends ConsumerStatefulWidget {
  const DashboardPage({super.key});

  @override
  ConsumerState<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends ConsumerState<DashboardPage> {
  DashboardMetrics? _metrics;
  DashboardInsights? _insights;
  List<PlanedCigarreteData> _pendingConfirmations = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadDashboard();
  }

  Future<void> _loadDashboard() async {
    final database = ref.read(databaseProvider);
    try {
      var plan = await database.dailyPlanDao.getTodayPlan();
      if (plan == null) {
        await PlanManager(database).createPlanCigarretes();
        plan = await database.dailyPlanDao.getTodayPlan();
      }
      final profile = await database.userProfileDao.getLastUserProfile();
      final unplannedEvents = await database.smokingEventDao
          .getUnplannedEventsForDate(DateTime.now());
      final allPlannedCigarettes = await database.planedCigarreteDao
          .getAllPlanedCigarretes();
      final allSmokingEvents = await database.smokingEventDao
          .getAllSmokingEvents();
      final pendingConfirmations = await database.planedCigarreteDao
          .getPendingConfirmations();
      final plannedCigarettes = plan == null
          ? <PlanedCigarreteData>[]
          : await database.planedCigarreteDao.getForPlanId(plan.id);
      final smoked = plannedCigarettes
          .where((cigarette) => cigarette.status == CigarreteStatus.smoked)
          .length;
      final missed = plannedCigarettes
          .where((cigarette) => cigarette.status == CigarreteStatus.missed)
          .length;
      final cumulativeMissed = allPlannedCigarettes
          .where((cigarette) => cigarette.status == CigarreteStatus.missed)
          .length;
      final cumulativeUnplanned = allSmokingEvents
          .where((event) => !event.planned)
          .length;
      final pricePerCigarette =
          profile == null || profile.cigarettesPerPack == 0
          ? 0.0
          : profile.pricePerPack / profile.cigarettesPerPack;
      final metrics = DashboardMetrics(
        planned: plan?.targetCigarettes ?? 0,
        smoked: smoked,
        missed: missed,
        unplanned: unplannedEvents.length,
        pricePerCigarette: pricePerCigarette,
        cumulativeMissed: cumulativeMissed,
        cumulativeUnplanned: cumulativeUnplanned,
      );
      final insights = buildDashboardInsights(
        now: DateTime.now(),
        todayCigarettes: plannedCigarettes,
        allSmokingEvents: allSmokingEvents,
        targetDate: profile?.targetDate,
      );

      if (!mounted) {
        return;
      }
      setState(() {
        _metrics = metrics;
        _insights = insights;
        _pendingConfirmations = pendingConfirmations;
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
    }
  }

  Future<void> _resolveConfirmation(
    PlanedCigarreteData cigarette,
    CigarreteStatus status,
  ) async {
    try {
      await ref
          .read(databaseProvider)
          .planedCigarreteDao
          .updatePlanedCigarrete(cigarette.copyWith(status: status));
      await _loadDashboard();
    } on Exception catch (error, stackTrace) {
      debugPrint('Error resolving planned cigarette confirmation: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  @override
  Widget build(BuildContext context) {
    final metrics = _metrics;
    final insights = _insights;
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (metrics == null || insights == null) {
      return const Center(child: Text('No se pudo cargar el resumen de hoy.'));
    }

    return RefreshIndicator(
      onRefresh: _loadDashboard,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Hoy',
            style: Theme.of(context).textTheme.displaySmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Text(
            'Tu plan, progreso y ahorro en un solo lugar.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 28),
          DashboardSavingsCard(metrics: metrics),
          const SizedBox(height: 16),
          if (_pendingConfirmations.isNotEmpty) ...[
            PendingConfirmationsCard(
              cigarettes: _pendingConfirmations,
              onSmoked: (cigarette) =>
                  _resolveConfirmation(cigarette, CigarreteStatus.smoked),
              onMissed: (cigarette) =>
                  _resolveConfirmation(cigarette, CigarreteStatus.missed),
            ),
            const SizedBox(height: 16),
          ],
          DailyPlanProgressCard(metrics: metrics),
          const SizedBox(height: 16),
          DashboardInsightsCard(insights: insights, now: DateTime.now()),
        ],
      ),
    );
  }
}

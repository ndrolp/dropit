import 'package:dropit/core/models/plan_manager.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/planed_cigarrete.dart';
import 'package:dropit/features/dashboard/components/dashboard_savings_card.dart';
import 'package:dropit/features/dashboard/components/dashboard_insights_card.dart';
import 'package:dropit/features/dashboard/components/daily_plan_progress_card.dart';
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
            'Tu día sin humo',
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            'Cada cigarrillo omitido suma tiempo y ahorro.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 24),
          DashboardSavingsCard(metrics: metrics),
          const SizedBox(height: 20),
          DailyPlanProgressCard(metrics: metrics),
          const SizedBox(height: 20),
          DashboardInsightsCard(insights: insights, now: DateTime.now()),
        ],
      ),
    );
  }
}

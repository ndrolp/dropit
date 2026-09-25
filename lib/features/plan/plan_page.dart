import 'package:dropit/core/models/PlanManager.dart';
import 'package:dropit/core/models/current_smokes.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/planed_cigarrete.dart';
import 'package:dropit/features/plan/components/cigarette_list_item.dart';
import 'package:dropit/features/plan/components/cigarette_plan_list.dart';
import 'package:dropit/features/plan/components/plan_summary_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' as drift;

class PlanPage extends ConsumerStatefulWidget {
  const PlanPage({super.key});

  @override
  ConsumerState<PlanPage> createState() => _PlanPageState();
}

class _PlanPageState extends ConsumerState<PlanPage> {
  List<PlanedCigarreteData> _plannedCigarettes = [];

  CurrentSmokes? _currentSmokes;

  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadPlan();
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

  Future<List<PlanedCigarreteData>> _getPlannedCigarettes(
    AppDatabase db,
  ) async {
    var plan = await db.dailyPlanDao.getTodayPlan();

    if (plan == null) {
      final manager = PlanManager(db);

      await manager.createPlanCigarretes(db);

      plan = await db.dailyPlanDao.getTodayPlan();
    }

    if (plan == null) {
      return [];
    }

    debugPrint('Plan: $plan');

    return db.planedCigarreteDao.getForPlanId(plan.id);
  }

  Future<void> _loadPlan() async {
    final db = ref.read(databaseProvider);

    try {
      final cigarettes = await _getPlannedCigarettes(db);

      final currentSmokes = _getCurrentSmokes();

      await currentSmokes.getPieChartData();

      if (!mounted) return;

      setState(() {
        _plannedCigarettes = cigarettes;
        _currentSmokes = currentSmokes;
        _loading = false;
      });
    } catch (e, stackTrace) {
      debugPrint('Error loading plan: $e');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) return;

      setState(() {
        _loading = false;
      });
    }
  }

  Future<void> _refreshPlan() async {
    debugPrint('REFRESH START');

    final db = ref.read(databaseProvider);

    try {
      final cigarettes = await _getPlannedCigarettes(db);

      final currentSmokes = _getCurrentSmokes();

      await currentSmokes.getPieChartData();

      if (!mounted) return;

      setState(() {
        _plannedCigarettes = cigarettes;
        _currentSmokes = currentSmokes;
      });

      debugPrint('REFRESHED: ${cigarettes.length} cigarettes');
    } catch (e, stackTrace) {
      debugPrint('Error refreshing plan: $e');
      debugPrintStack(stackTrace: stackTrace);
    }

    debugPrint('REFRESH END');
  }

  Future<void> _handleCigaretteAction(
    PlanedCigarreteData cigarette,
    CigaretteAction action,
  ) async {
    final db = ref.read(databaseProvider);

    debugPrint(
      'Updating cigarette ${cigarette.id}: '
      '${cigarette.status} -> $action',
    );

    switch (action) {
      case CigaretteAction.smoked:
        await db.planedCigarreteDao.updatePlanedCigarrete(
          cigarette.copyWith(
            status: CigarreteStatus.smoked,
            actualTime: drift.Value(DateTime.now()),
          ),
        );
        break;

      case CigaretteAction.notSmoked:
        await db.planedCigarreteDao.updatePlanedCigarrete(
          cigarette.copyWith(status: CigarreteStatus.missed),
        );
        break;
    }

    // Verify that the database was actually updated.
    final updated = await db.planedCigarreteDao.getForPlanId(cigarette.planId);

    final updatedCigarette = updated.firstWhere((c) => c.id == cigarette.id);

    debugPrint('DB STATUS AFTER UPDATE: ${updatedCigarette.status}');

    // Reload list and statistics.
    await _refreshPlan();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          // ==========================================
          // FIXED SUMMARY
          // ==========================================
          PlanSummaryCard(currentSmokes: _currentSmokes),

          const SizedBox(height: 10),

          // ==========================================
          // SCROLLABLE CIGARETTE LIST
          // ==========================================
          Expanded(
            child: RefreshIndicator(
              onRefresh: _refreshPlan,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: CigarettePlanList(
                  cigarettes: _plannedCigarettes,
                  loading: _loading,
                  onAction: _handleCigaretteAction,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

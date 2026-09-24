import 'package:dropit/app/theme.dart';
import 'package:dropit/core/models/PlanManager.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/planed_cigarrete.dart';
import 'package:dropit/features/plan/components/cigarette_list_item.dart';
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
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadPlan();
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

      if (!mounted) return;

      setState(() {
        _plannedCigarettes = cigarettes;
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

      if (!mounted) return;

      setState(() {
        _plannedCigarettes = cigarettes;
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

    await _refreshPlan();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: RefreshIndicator(
        onRefresh: _refreshPlan,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.sizeOf(context).height,
            ),
            child: Column(
              spacing: 10,
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.0),
                    color: AppColors.green.withAlpha(40),
                    border: Border.all(color: AppColors.green, width: 1.0),
                  ),
                  padding: const EdgeInsets.all(16.0),
                  alignment: Alignment.center,
                  child: const Text('Plan del día'),
                ),

                if (_loading)
                  const Padding(
                    padding: EdgeInsets.all(32),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (_plannedCigarettes.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(32),
                    child: Center(child: Text('No hay plan disponible')),
                  )
                else
                  Column(
                    children: List.generate(_plannedCigarettes.length, (index) {
                      final cigarette = _plannedCigarettes[index];

                      final isLast = index == _plannedCigarettes.length - 1;

                      return CigaretteListItem(
                        number: index + 1,
                        plannedTime: cigarette.planedTime,
                        status: cigarette.status,
                        isLast: isLast,
                        onAction: (action) =>
                            _handleCigaretteAction(cigarette, action),
                      );
                    }),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

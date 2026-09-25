import 'package:dropit/app/theme.dart';
import 'package:dropit/core/models/PlanManager.dart';
import 'package:dropit/core/models/current_smokes.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/planed_cigarrete.dart';
import 'package:dropit/features/plan/components/cigarette_list_item.dart';
import 'package:fl_chart/fl_chart.dart';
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

      // Load the current data from the database.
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

      // Reload statistics from the database.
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

    // Reload both the list and the statistics/chart.
    await _refreshPlan();
  }

  Widget _buildSummaryCard() {
    final currentSmokes = _currentSmokes;

    if (currentSmokes == null) {
      return const SizedBox.shrink();
    }

    final total = currentSmokes.totalSmokes;
    final smoked = currentSmokes.smoked;
    final missed = currentSmokes.missed;
    final extras = currentSmokes.extras;

    final remaining = total - smoked - missed;

    final percentage = total > 0 ? (smoked / total * 100).round() : 0;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.0),
        color: AppColors.green.withAlpha(40),
        border: Border.all(color: AppColors.green, width: 1.0),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Plan del día',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              // =========================
              // DONUT CHART
              // =========================
              SizedBox(
                width: 150,
                height: 150,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    PieChart(
                      PieChartData(
                        sectionsSpace: 2,
                        centerSpaceRadius: 45,
                        startDegreeOffset: -90,
                        sections: [
                          if (smoked > 0)
                            PieChartSectionData(
                              value: smoked.toDouble(),
                              title: '',
                              radius: 18,
                              color: AppColors.green,
                            ),

                          if (remaining > 0)
                            PieChartSectionData(
                              value: remaining.toDouble(),
                              title: '',
                              radius: 18,
                              color: Colors.grey.withAlpha(80),
                            ),

                          if (missed > 0)
                            PieChartSectionData(
                              value: missed.toDouble(),
                              title: '',
                              radius: 18,
                              color: Colors.redAccent,
                            ),

                          if (extras > 0)
                            PieChartSectionData(
                              value: extras.toDouble(),
                              title: '',
                              radius: 18,
                              color: Colors.orangeAccent,
                            ),
                        ],
                      ),
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeInOut,
                    ),

                    // =========================
                    // CENTER TEXT
                    // =========================
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '$percentage%',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Text(
                          'completado',
                          style: TextStyle(fontSize: 11),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 20),

              // =========================
              // STATISTICS
              // =========================
              Expanded(
                child: Column(
                  children: [
                    _buildStatRow(
                      label: 'Planeados',
                      value: '$total',
                      icon: Icons.event_note,
                    ),

                    const SizedBox(height: 8),

                    _buildStatRow(
                      label: 'Fumados',
                      value: '$smoked',
                      icon: Icons.smoking_rooms,
                    ),

                    const SizedBox(height: 8),

                    _buildStatRow(
                      label: 'Pendientes',
                      value: '$remaining',
                      icon: Icons.schedule,
                    ),

                    const SizedBox(height: 8),

                    _buildStatRow(
                      label: 'No fumados',
                      value: '$missed',
                      icon: Icons.check_circle_outline,
                    ),

                    if (extras > 0) ...[
                      const SizedBox(height: 8),

                      _buildStatRow(
                        label: 'Extras',
                        value: '$extras',
                        icon: Icons.add_circle_outline,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatRow({
    required String label,
    required String value,
    required IconData icon,
  }) {
    return Row(
      children: [
        Icon(icon, size: 18),

        const SizedBox(width: 8),

        Expanded(child: Text(label, overflow: TextOverflow.ellipsis)),

        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildCigaretteList() {
    if (_loading) {
      return const Padding(
        padding: EdgeInsets.all(32),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (_plannedCigarettes.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(32),
        child: Center(child: Text('No hay plan disponible')),
      );
    }

    return Column(
      children: List.generate(_plannedCigarettes.length, (index) {
        final cigarette = _plannedCigarettes[index];

        final isLast = index == _plannedCigarettes.length - 1;

        return CigaretteListItem(
          number: index + 1,
          plannedTime: cigarette.planedTime,
          status: cigarette.status,
          isLast: isLast,
          onAction: (action) => _handleCigaretteAction(cigarette, action),
        );
      }),
    );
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
              children: [_buildSummaryCard(), _buildCigaretteList()],
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:dropit/app/theme.dart';
import 'package:dropit/core/models/PlanManager.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/planed_cigarrete.dart';
import 'package:dropit/features/plan/components/cigarette_list_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class PlanPage extends ConsumerStatefulWidget {
  const PlanPage({super.key});

  @override
  ConsumerState<PlanPage> createState() => _PlanPageState();
}

class _PlanPageState extends ConsumerState<PlanPage> {
  late Future<List<PlanedCigarreteData>> _plannedCigarettesFuture;

  @override
  void initState() {
    super.initState();

    final db = ref.read(databaseProvider);
    _plannedCigarettesFuture = _getPlannedCigarettes(db);
  }

  Future<List<PlanedCigarreteData>> _getPlannedCigarettes(
    AppDatabase db,
  ) async {
    DailyPlanData? plan = await db.dailyPlanDao.getTodayPlan();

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

  Future<void> _refreshPlan() async {
    final db = ref.read(databaseProvider);

    final newFuture = _getPlannedCigarettes(db);

    setState(() {
      _plannedCigarettesFuture = newFuture;
    });

    await newFuture;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: RefreshIndicator(
        onRefresh: _refreshPlan,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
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

              FutureBuilder<List<PlanedCigarreteData>>(
                future: _plannedCigarettesFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Padding(
                      padding: EdgeInsets.all(32),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }

                  if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  }

                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Padding(
                      padding: EdgeInsets.all(32),
                      child: Center(child: Text('No hay plan disponible')),
                    );
                  }

                  final plannedCigarettes = snapshot.data!;

                  return Column(
                    children: List.generate(plannedCigarettes.length, (index) {
                      final cigarette = plannedCigarettes[index];
                      final isLast = index == plannedCigarettes.length - 1;

                      return CigaretteListItem(
                        number: index + 1,
                        plannedTime: cigarette.planedTime,
                        status: cigarette.status,
                        isLast: isLast,
                        onAction: (action) async {
                          final db = ref.read(databaseProvider);

                          switch (action) {
                            case CigaretteAction.smoked:
                              await db.planedCigarreteDao.updatePlanedCigarrete(
                                cigarette.copyWith(
                                  status: CigarreteStatus.smoked,
                                ),
                              );

                              break;
                            case CigaretteAction.notSmoked:
                              await db.planedCigarreteDao.updatePlanedCigarrete(
                                cigarette.copyWith(
                                  status: CigarreteStatus.missed,
                                ),
                              );
                          }

                          await _refreshPlan();
                        },
                      );
                    }),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

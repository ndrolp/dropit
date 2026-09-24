import 'package:dropit/app/theme.dart';
import 'package:dropit/core/models/PlanManager.dart';
import 'package:dropit/database/database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:timelines_plus/timelines_plus.dart';

class PlanPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<PlanPage> createState() => _PlanPageState();
}

class _PlanPageState extends ConsumerState<PlanPage> {
  @override
  Widget build(BuildContext context) {
    final db = ref.watch(databaseProvider);

    getPlanedCigarretes() async {
      //await db.dailyPlanDao.deleteAllDailyPlans();
      DailyPlanData? lastPlan = await db.dailyPlanDao.getTodayPlan();
      if (lastPlan == null) {
        final manager = PlanManager(db);
        await manager.createPlanCigarretes(db);
        lastPlan = await db.dailyPlanDao.getTodayPlan();
      }

      print("Last plan: $lastPlan");
      return db.planedCigarreteDao.getForPlanId(lastPlan!.id);
    }

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SingleChildScrollView(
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
              alignment: AlignmentGeometry.center,
              child: Text("Plan del día"),
            ),
            FutureBuilder<List<PlanedCigarreteData>>(
              future: getPlanedCigarretes(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('No hay plan disponible'));
                } else {
                  final planedCigarretes = snapshot.data!;
                  return Column(
                    children: List.generate(planedCigarretes.length, (index) {
                      final cigarette = planedCigarretes[index];
                      final isLast = index == planedCigarretes.length - 1;

                      return IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // LEFT: time
                            Expanded(
                              flex: 2,
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  right: 12,
                                  top: 16,
                                ),
                                child: Text(
                                  DateFormat('HH:mm')
                                      .format(cigarette.planedTime),
                                  textAlign: TextAlign.right,
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ),
                            ),

                            // TIMELINE
                            SizedBox(
                              width: 32,
                              child: Column(
                                children: [
                                  // Dot
                                  Container(
                                    width: 14,
                                    height: 14,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: AppColors.green,
                                    ),
                                  ),

                                  // Vertical line
                                  if (!isLast)
                                    Expanded(
                                      child: Container(
                                        width: 2,
                                        color: AppColors.green.withAlpha(100),
                                      ),
                                    ),
                                ],
                              ),
                            ),

                            // RIGHT: card
                            Expanded(
                              flex: 8,
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  left: 12,
                                  bottom: 16,
                                ),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: AppColors.green.withAlpha(10),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(16),
                                    child: Text(
                                      'Cigarrillo ${index + 1}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

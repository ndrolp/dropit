import 'package:dropit/app/theme.dart';
import 'package:dropit/core/models/PlanManager.dart';
import 'package:dropit/database/database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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
      child: ListView(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.0),
              color: AppColors.yellow.withAlpha(100),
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
                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: planedCigarretes.length,
                  itemBuilder: (context, index) {
                    final planedCigarrete = planedCigarretes[index];
                    return Card(
                      child: ListTile(
                        title: Text('Cigarrillo ${index + 1}'),
                        subtitle: Text(
                          'Hora programada: ${planedCigarrete.planedTime}',
                        ),
                      ),
                    );
                  },
                );
              }
            },
          ),
        ],
      ),
    );
  }
}

import 'package:dropit/app/theme.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';
import 'package:fl_chart/fl_chart.dart';

class CurrentSmokes {
  int totalSmokes;
  int smoked;
  int missed;
  int extras;
  AppDatabase db;

  CurrentSmokes({
    required this.totalSmokes,
    required this.smoked,
    required this.missed,
    required this.extras,
    required this.db,
  });

  Future<void> updateCurrentSmokes() async {
    final plan = await db.dailyPlanDao.getTodayPlan();
    if (plan == null) {
      totalSmokes = 0;
      smoked = 0;
      missed = 0;
      extras = 0;
      return;
    }

    final plannedCigarettes = await db.plannedCigaretteDao.getForPlanId(
      plan.id,
    );
    totalSmokes = plannedCigarettes.length;
    smoked = plannedCigarettes
        .where((c) => c.status == CigaretteStatus.smoked)
        .length;
    missed = plannedCigarettes
        .where((c) => c.status == CigaretteStatus.skipped)
        .length;
    extras = await db.smokingEventDao.getTodaySmokingEventsCount();
  }

  Future<PieChartData> getPieChartData() async {
    await updateCurrentSmokes();
    return PieChartData(
      sections: [
        PieChartSectionData(
          value: smoked.toDouble(),
          color: AppColors.green,
          title: 'Fumados: $smoked',
        ),
        PieChartSectionData(
          value: missed.toDouble(),
          color: AppColors.cream,
          title: 'Omitidos: $missed',
        ),
        PieChartSectionData(
          value: extras.toDouble(),
          color: AppColors.yellow,
          title: 'Extras: $extras',
        ),
      ],
      sectionsSpace: 2,
      centerSpaceRadius: 40,
    );
  }
}

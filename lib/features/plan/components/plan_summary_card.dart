import 'package:dropit/app/theme.dart';
import 'package:dropit/core/models/current_smokes.dart';
import 'package:dropit/features/plan/components/plan_stat_row.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:dropit/l10n/app_localizations.dart';

class PlanSummaryCard extends StatelessWidget {
  final CurrentSmokes? currentSmokes;

  const PlanSummaryCard({super.key, required this.currentSmokes});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (currentSmokes == null) {
      return const SizedBox.shrink();
    }

    final total = currentSmokes!.totalSmokes;
    final smoked = currentSmokes!.smoked;
    final missed = currentSmokes!.missed;
    final extras = currentSmokes!.extras;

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
          Text(
            l10n.dayPlan,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 16),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDonutChart(
                smoked: smoked,
                remaining: remaining,
                missed: missed,
                extras: extras,
                percentage: percentage,
                completed: l10n.completed,
              ),

              const SizedBox(width: 20),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    PlanStatRow(
                      label: l10n.planned,
                      value: '$total',
                      icon: Icons.event_note,
                    ),

                    const SizedBox(height: 8),

                    PlanStatRow(
                      label: l10n.smoked,
                      value: '$smoked',
                      icon: Icons.smoking_rooms,
                    ),

                    const SizedBox(height: 8),

                    PlanStatRow(
                      label: l10n.pending,
                      value: '$remaining',
                      icon: Icons.schedule,
                    ),

                    const SizedBox(height: 8),

                    PlanStatRow(
                      label: l10n.notSmoked,
                      value: '$missed',
                      icon: Icons.check_circle_outline,
                    ),

                    if (extras > 0) ...[
                      const SizedBox(height: 8),

                      PlanStatRow(
                        label: l10n.extras,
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

  Widget _buildDonutChart({
    required int smoked,
    required int remaining,
    required int missed,
    required int extras,
    required int percentage,
    required String completed,
  }) {
    return SizedBox(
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

              Text(completed, style: const TextStyle(fontSize: 11)),
            ],
          ),
        ],
      ),
    );
  }
}

import 'package:dropit/app/theme.dart';
import 'package:dropit/features/dashboard/dashboard_metrics.dart';
import 'package:flutter/material.dart';

class DailyPlanProgressCard extends StatelessWidget {
  const DailyPlanProgressCard({super.key, required this.metrics});

  final DashboardMetrics metrics;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.today_outlined, color: AppColors.green),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Progreso del plan de hoy',
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
              Text(
                '${metrics.progressPercent}%',
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              minHeight: 10,
              value: metrics.progress,
              backgroundColor: AppColors.cream,
              color: AppColors.green,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${metrics.handled} de ${metrics.planned} cigarrillos resueltos',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 18),
          LayoutBuilder(
            builder: (context, constraints) {
              final itemWidth = (constraints.maxWidth - 12) / 2;
              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  SizedBox(
                    width: itemWidth,
                    child: _PlanStat(
                      label: 'Fumados',
                      value: metrics.smoked,
                      color: AppColors.coral,
                    ),
                  ),
                  SizedBox(
                    width: itemWidth,
                    child: _PlanStat(
                      label: 'Omitidos',
                      value: metrics.missed,
                      color: AppColors.green,
                    ),
                  ),
                  SizedBox(
                    width: itemWidth,
                    child: _PlanStat(
                      label: 'Extras',
                      value: metrics.unplanned,
                      color: AppColors.yellow,
                    ),
                  ),
                  SizedBox(
                    width: itemWidth,
                    child: _PlanStat(
                      label: 'Pendientes',
                      value: metrics.remaining,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _PlanStat extends StatelessWidget {
  const _PlanStat({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final int value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value.toString(),
          style: Theme.of(context).textTheme.titleMedium
              ?.copyWith(color: color, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.labelSmall,
        ),
      ],
    );
  }
}

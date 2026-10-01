import 'package:dropit/app/theme.dart';
import 'package:dropit/features/dashboard/dashboard_insights.dart';
import 'package:flutter/material.dart';

class DashboardInsightsCard extends StatelessWidget {
  const DashboardInsightsCard({
    super.key,
    required this.insights,
    required this.now,
  });

  final DashboardInsights insights;
  final DateTime now;

  String _formatTime(DateTime dateTime) {
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  @override
  Widget build(BuildContext context) {
    final pendingTime = insights.pendingTime;
    final isOverdue = pendingTime != null && pendingTime.isBefore(now);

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
              const Icon(Icons.insights_outlined, color: AppColors.green),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Más datos para hoy',
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          if (pendingTime != null) ...[
            const SizedBox(height: 18),
            _InsightRow(
              icon: isOverdue
                  ? Icons.priority_high_outlined
                  : Icons.schedule_outlined,
              title: isOverdue
                  ? 'Cigarrillo pendiente desde ${_formatTime(pendingTime)}'
                  : 'Próximo cigarrillo a las ${_formatTime(pendingTime)}',
              subtitle: insights.pendingAdvice,
              color: isOverdue ? AppColors.coral : AppColors.green,
            ),
          ],
          if (insights.topUnplannedTrigger != null) ...[
            const SizedBox(height: 16),
            _InsightRow(
              icon: Icons.local_fire_department_outlined,
              title: 'Desencadenante más frecuente',
              subtitle: insights.topUnplannedTrigger,
              color: AppColors.coral,
            ),
          ],
          if (insights.totalUnplanned > 0) ...[
            const SizedBox(height: 16),
            _InsightRow(
              icon: Icons.add_alert_outlined,
              title: '${insights.totalUnplanned} cigarrillos no planificados',
              subtitle: 'Registrados en total',
              color: AppColors.yellow,
            ),
          ],
          if (insights.daysUntilTarget != null) ...[
            const SizedBox(height: 16),
            _InsightRow(
              icon: Icons.flag_outlined,
              title: insights.daysUntilTarget == 0
                  ? 'Tu fecha objetivo es hoy'
                  : 'Faltan ${insights.daysUntilTarget} días para tu objetivo',
              subtitle: 'Sigue construyendo tu progreso.',
              color: AppColors.green,
            ),
          ],
        ],
      ),
    );
  }
}

class _InsightRow extends StatelessWidget {
  const _InsightRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 22, color: color),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(fontWeight: FontWeight.w600),
              ),
              if (subtitle?.trim().isNotEmpty ?? false) ...[
                const SizedBox(height: 2),
                Text(subtitle!, style: Theme.of(context).textTheme.bodySmall),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

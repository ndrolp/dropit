import 'package:dropit/app/theme.dart';
import 'package:dropit/features/dashboard/dashboard_metrics.dart';
import 'package:flutter/material.dart';

class DashboardSavingsCard extends StatelessWidget {
  const DashboardSavingsCard({super.key, required this.metrics});

  final DashboardMetrics metrics;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.greenDark,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.savings_outlined, color: AppColors.yellow),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Ahorro confirmado acumulado',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: _SavingsValue(
                  value: '${metrics.timeSavedMinutes} min',
                  label: 'tiempo ahorrado',
                  icon: Icons.timer_outlined,
                ),
              ),
              Container(width: 1, height: 58, color: Colors.white24),
              Expanded(
                child: _SavingsValue(
                  value: metrics.moneySaved.toStringAsFixed(2),
                  label: 'ahorro estimado',
                  icon: Icons.account_balance_wallet_outlined,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Basado en ${metrics.netSkipped} cigarrillo${metrics.netSkipped == 1 ? '' : 's'} omitido${metrics.netSkipped == 1 ? '' : 's'} sin reemplazar.',
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _SavingsValue extends StatelessWidget {
  const _SavingsValue({
    required this.value,
    required this.label,
    required this.icon,
  });

  final String value;
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: AppColors.yellow),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

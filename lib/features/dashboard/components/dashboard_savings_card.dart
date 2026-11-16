import 'package:dropit/core/models/currency.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class DashboardSavingsCard extends StatelessWidget {
  const DashboardSavingsCard({
    super.key,
    required this.avoided,
    required this.savings,
    this.currencyCode = 'EUR',
  });

  /// Rough time one cigarette takes, for the "time saved" figure.
  static const minutesPerCigarette = 5;

  /// Cigarettes avoided compared to Baseline over finished tracked days.
  final int avoided;
  final double savings;
  final String currencyCode;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.savings_outlined, color: colors.primary),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.cumulativeSavings,
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: _SavingsValue(
                    value: '${avoided * minutesPerCigarette} min',
                    label: l10n.timeSaved,
                    icon: Icons.timer_outlined,
                    color: colors.primary,
                  ),
                ),
                Container(
                  width: 1,
                  height: 58,
                  color: Theme.of(context).colorScheme.outlineVariant,
                ),
                Expanded(
                  child: _SavingsValue(
                    value: formatCurrency(
                      amount: savings,
                      currencyCode: currencyCode,
                      locale: Localizations.localeOf(context).toString(),
                    ),
                    label: l10n.estimatedSavings,
                    icon: Icons.account_balance_wallet_outlined,
                    color: colors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              l10n.savingsBasedOn(avoided),
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: colors.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}

class _SavingsValue extends StatelessWidget {
  const _SavingsValue({
    required this.value,
    required this.label,
    required this.icon,
    required this.color,
  });

  final String value;
  final String label;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}

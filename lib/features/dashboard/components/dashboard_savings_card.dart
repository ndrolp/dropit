import 'package:dropit/app/theme.dart';
import 'package:dropit/core/components/tone_badge.dart';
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
    final pastels = Pastels.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CardHeader(
              icon: Icons.savings_outlined,
              title: l10n.cumulativeSavings,
              tone: pastels.mint,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _SavingsValue(
                    value: '${avoided * minutesPerCigarette} min',
                    label: l10n.timeSaved,
                    icon: Icons.timer_outlined,
                    tone: pastels.sky,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _SavingsValue(
                    value: formatCurrency(
                      amount: savings,
                      currencyCode: currencyCode,
                      locale: Localizations.localeOf(context).toString(),
                    ),
                    label: l10n.estimatedSavings,
                    icon: Icons.account_balance_wallet_outlined,
                    tone: pastels.mint,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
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
    required this.tone,
  });

  final String value;
  final String label;
  final IconData icon;
  final StatusTone tone;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: tone.fill,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: tone.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: tone.ink),
          const SizedBox(height: 10),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: textTheme.headlineMedium?.copyWith(color: tone.ink),
            ),
          ),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.labelMedium?.copyWith(color: tone.ink),
          ),
        ],
      ),
    );
  }
}

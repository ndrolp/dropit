import 'package:dropit/app/theme.dart';
import 'package:dropit/core/components/tone_badge.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class PendingConfirmationsCard extends StatelessWidget {
  const PendingConfirmationsCard({
    super.key,
    required this.count,
    required this.onReview,
  });

  final int count;
  final VoidCallback onReview;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CardHeader(
              icon: Icons.history_toggle_off_rounded,
              title: l10n.reviewPastDays,
              tone: StatusColors.of(context).pending,
            ),
            const SizedBox(height: 6),
            Text(
              l10n.reviewDescription,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: colors.onSurfaceVariant),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: onReview,
              icon: const Icon(Icons.fact_check_outlined),
              label: Text(l10n.reviewCigarettes(count)),
            ),
          ],
        ),
      ),
    );
  }
}

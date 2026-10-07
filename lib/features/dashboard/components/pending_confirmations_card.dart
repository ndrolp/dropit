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
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.history_toggle_off_outlined,
                  color: colors.secondary,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Revisa días anteriores',
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Estos cigarrillos no quedaron registrados. Confírmalos para que tus datos sean precisos.',
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: colors.onSurfaceVariant),
            ),
            const SizedBox(height: 16),
            FilledButton.tonalIcon(
              onPressed: onReview,
              icon: const Icon(Icons.fact_check_outlined),
              label: Text('Revisar $count cigarrillo${count == 1 ? '' : 's'}'),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:dropit/database/database.dart';
import 'package:flutter/material.dart';

class PendingConfirmationsCard extends StatelessWidget {
  const PendingConfirmationsCard({
    super.key,
    required this.cigarettes,
    required this.onSmoked,
    required this.onMissed,
  });

  final List<PlanedCigarreteData> cigarettes;
  final ValueChanged<PlanedCigarreteData> onSmoked;
  final ValueChanged<PlanedCigarreteData> onMissed;

  String _formatDateTime(DateTime value) {
    final day = value.day.toString().padLeft(2, '0');
    final month = value.month.toString().padLeft(2, '0');
    final hour = value.hour.toString().padLeft(2, '0');
    final minute = value.minute.toString().padLeft(2, '0');
    return '$day/$month · $hour:$minute';
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).colorScheme.secondaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.history_toggle_off_outlined,
                  color: Theme.of(context).colorScheme.onSecondaryContainer,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Revisa días anteriores',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSecondaryContainer,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Estos cigarrillos no quedaron registrados. Confírmalos para que tus datos sean precisos.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSecondaryContainer,
              ),
            ),
            for (final cigarette in cigarettes) ...[
              const SizedBox(height: 16),
              Text(
                _formatDateTime(cigarette.planedTime),
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSecondaryContainer,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  OutlinedButton.icon(
                    onPressed: () => onSmoked(cigarette),
                    icon: const Icon(Icons.smoking_rooms_outlined, size: 18),
                    label: const Text('Lo fumé'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => onMissed(cigarette),
                    icon: const Icon(Icons.check_outlined, size: 18),
                    label: const Text('No lo fumé'),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

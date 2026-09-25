import 'package:dropit/database/tables/planed_cigarrete.dart';
import 'package:flutter/material.dart';

enum CigaretteAction { smoked, notSmoked }

class CigaretteListItem extends StatelessWidget {
  final int number;
  final DateTime plannedTime;
  final bool isLast;
  final ValueChanged<CigaretteAction>? onAction;
  final CigarreteStatus status;

  const CigaretteListItem({
    super.key,
    required this.number,
    required this.plannedTime,
    required this.isLast,
    required this.status,
    this.onAction,
  });

  Color _statusColor(BuildContext context) {
    switch (status) {
      case CigarreteStatus.smoked:
        return Colors.green;

      case CigarreteStatus.missed:
        return Colors.amber.shade700;

      case CigarreteStatus.planed:
        return Colors.grey;
    }
  }

  IconData _statusIcon() {
    switch (status) {
      case CigarreteStatus.smoked:
        return Icons.check;

      case CigarreteStatus.missed:
        return Icons.close;

      case CigarreteStatus.planed:
        return Icons.schedule;
    }
  }

  String _statusTitle() {
    switch (status) {
      case CigarreteStatus.smoked:
        return 'Cigarrillo fumado';

      case CigarreteStatus.missed:
        return 'Cigarrillo omitido';

      case CigarreteStatus.planed:
        return 'Cigarrillo $number';
    }
  }

  String _statusSubtitle() {
    switch (status) {
      case CigarreteStatus.smoked:
        return 'Lo fumaste';

      case CigarreteStatus.missed:
        return 'No lo fumaste';

      case CigarreteStatus.planed:
        return 'Programado para las ${_formatTime()}';
    }
  }

  String _formatTime() {
    return '${plannedTime.hour.toString().padLeft(2, '0')}:'
        '${plannedTime.minute.toString().padLeft(2, '0')}';
  }

  Future<void> _showActionModal(BuildContext context) async {
    final action = await showModalBottomSheet<CigaretteAction>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '¿Qué pasó con este cigarrillo?',
                  style: Theme.of(context).textTheme.titleLarge,
                ),

                const SizedBox(height: 8),

                Text(
                  'Estaba programado para las ${_formatTime()}',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),

                const SizedBox(height: 16),

                _ActionTile(
                  icon: Icons.smoking_rooms,
                  title: 'Lo fumé',
                  subtitle: 'Fumé este cigarrillo',
                  onTap: () {
                    Navigator.pop(context, CigaretteAction.smoked);
                  },
                ),

                _ActionTile(
                  icon: Icons.close,
                  title: 'No lo fumé',
                  subtitle: 'Decidí no fumarlo',
                  onTap: () {
                    Navigator.pop(context, CigaretteAction.notSmoked);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );

    if (action != null) {
      onAction?.call(action);
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _statusColor(context);
    final isPending = status == CigarreteStatus.planed;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // TIME
          Expanded(
            flex: 2,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Text(
                  _formatTime(),
                  textAlign: TextAlign.right,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: isPending
                        ? Theme.of(context).colorScheme.onSurface
                        : color,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),

          // TIMELINE
          SizedBox(
            width: 32,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // LINE
                if (!isLast)
                  Positioned(
                    top: 0,
                    bottom: 0,
                    child: Container(width: 2, color: color.withAlpha(100)),
                  ),

                // CIRCLE
                Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: color,
                  ),
                  child: Icon(_statusIcon(), size: 10, color: Colors.white),
                ),
              ],
            ),
          ),

          // CIGARETTE CARD
          Expanded(
            flex: 8,
            child: Padding(
              padding: const EdgeInsets.only(left: 12, bottom: 16),
              child: Material(
                color: color.withAlpha(15),
                borderRadius: BorderRadius.circular(10),
                child: InkWell(
                  borderRadius: BorderRadius.circular(10),
                  onTap: isPending ? () => _showActionModal(context) : null,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: color.withAlpha(45)),
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        // STATUS ICON
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: color.withAlpha(30),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(_statusIcon(), color: color),
                        ),

                        const SizedBox(width: 12),

                        // TEXT
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _statusTitle(),
                                style: Theme.of(context).textTheme.titleMedium
                                    ?.copyWith(fontWeight: FontWeight.w600),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _statusSubtitle(),
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurface
                                          .withAlpha(160),
                                    ),
                              ),
                            ],
                          ),
                        ),

                        // CHEVRON
                        if (isPending)
                          Icon(
                            Icons.chevron_right,
                            color: Theme.of(context).colorScheme.onSurface
                                .withAlpha(120),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _ActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(child: Icon(icon)),
      title: Text(title),
      subtitle: Text(subtitle),
      onTap: onTap,
    );
  }
}

import 'package:dropit/database/tables/planed_cigarrete.dart';
import 'package:flutter/material.dart';

enum CigaretteAction { smoked, notSmoked }

class CigaretteListItem extends StatelessWidget {
  final int number;
  final DateTime plannedTime;
  final bool isLast;
  final ValueChanged<CigaretteAction>? onAction;
  final CigarreteStatus status;
  final String? notes;

  const CigaretteListItem({
    super.key,
    required this.number,
    required this.plannedTime,
    required this.isLast,
    required this.status,
    this.notes,
    this.onAction,
  });

  bool get _hasNotes => notes?.trim().isNotEmpty ?? false;

  Color _statusColor(BuildContext context) {
    switch (status) {
      case CigarreteStatus.smoked:
        return Colors.green;

      case CigarreteStatus.missed:
        return Colors.amber.shade700;
      case CigarreteStatus.pendingConfirmation:
        return Theme.of(context).colorScheme.outline;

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
      case CigarreteStatus.pendingConfirmation:
        return Icons.help_outline;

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
      case CigarreteStatus.pendingConfirmation:
        return 'Sin confirmar';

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
      case CigarreteStatus.pendingConfirmation:
        return 'Revisa este cigarrillo anterior';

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

                if (_hasNotes) ...[
                  const SizedBox(height: 8),
                  Text(
                    'Sugerencia',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(notes!, style: Theme.of(context).textTheme.bodySmall),
                ],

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
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // STATUS ICON
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: color.withAlpha(30),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(_statusIcon(), size: 18, color: color),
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
                              const SizedBox(height: 2),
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
                              if (_hasNotes) ...[
                                const SizedBox(height: 4),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Icon(
                                      Icons.lightbulb_outline,
                                      size: 14,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .primary,
                                    ),
                                    const SizedBox(width: 4),
                                    Expanded(
                                      child: Text(
                                        notes!,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .onSurfaceVariant,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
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

class UnplannedSmokingEventListItem extends StatelessWidget {
  const UnplannedSmokingEventListItem({
    super.key,
    required this.smokedAt,
    required this.trigger,
    required this.notes,
    required this.isLast,
  });

  final DateTime smokedAt;
  final String trigger;
  final String notes;
  final bool isLast;

  String _formatTime() {
    return '${smokedAt.hour.toString().padLeft(2, '0')}:'
        '${smokedAt.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    const color = Colors.deepOrange;
    final hasTrigger = trigger.trim().isNotEmpty;
    final hasNotes = notes.trim().isNotEmpty;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 2,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Text(
                  _formatTime(),
                  textAlign: TextAlign.right,
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(color: color, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),
          SizedBox(
            width: 32,
            child: Stack(
              alignment: Alignment.center,
              children: [
                if (!isLast)
                  Positioned(
                    top: 0,
                    bottom: 0,
                    child: Container(width: 2, color: color.withAlpha(100)),
                  ),
                Container(
                  width: 14,
                  height: 14,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: color,
                  ),
                  child: const Icon(
                    Icons.priority_high,
                    size: 10,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 8,
            child: Padding(
              padding: const EdgeInsets.only(left: 12, bottom: 16),
              child: Container(
                decoration: BoxDecoration(
                  color: color.withAlpha(15),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: color.withAlpha(45)),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: color.withAlpha(30),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.smoking_rooms,
                        size: 18,
                        color: color,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Cigarrillo no planificado',
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            hasTrigger
                                ? 'Desencadenante: $trigger'
                                : 'Registrado fuera del plan',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          if (hasNotes) ...[
                            const SizedBox(height: 4),
                            Text(
                              notes,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurfaceVariant,
                                  ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

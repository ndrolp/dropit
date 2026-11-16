import 'package:dropit/core/models/planner_advice.dart';
import 'package:dropit/app/theme.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';
import 'package:dropit/features/plan/plan_edit_action.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:dropit/domain/trigger.dart';
import 'package:flutter/material.dart';

class CigaretteListItem extends StatelessWidget {
  final int number;
  final DateTime plannedTime;
  final DateTime? actualTime;
  final bool isLast;
  final ValueChanged<PlanEditResult>? onAction;
  final CigaretteStatus status;
  final String? notes;

  const CigaretteListItem({
    super.key,
    required this.number,
    required this.plannedTime,
    this.actualTime,
    required this.isLast,
    required this.status,
    this.notes,
    this.onAction,
  });

  bool get _hasNotes => notes?.trim().isNotEmpty ?? false;

  Color _statusColor(BuildContext context) {
    switch (status) {
      case CigaretteStatus.smoked:
        return Theme.of(context).colorScheme.error;

      case CigaretteStatus.skipped:
        return Theme.of(context).colorScheme.primary;
      case CigaretteStatus.pendingConfirmation:
        return Theme.of(context).colorScheme.outline;

      case CigaretteStatus.scheduled:
        return Theme.of(context).colorScheme.onSurfaceVariant;
    }
  }

  String _formatTimeValue(DateTime value) =>
      '${value.hour.toString().padLeft(2, '0')}:${value.minute.toString().padLeft(2, '0')}';

  IconData _statusIcon() {
    switch (status) {
      case CigaretteStatus.smoked:
        return Icons.check;

      case CigaretteStatus.skipped:
        return Icons.close;
      case CigaretteStatus.pendingConfirmation:
        return Icons.help_outline;

      case CigaretteStatus.scheduled:
        return Icons.schedule;
    }
  }

  String _statusTitle(AppLocalizations l10n) {
    switch (status) {
      case CigaretteStatus.smoked:
        return l10n.cigaretteSmoked;

      case CigaretteStatus.skipped:
        return l10n.cigaretteSkipped;
      case CigaretteStatus.pendingConfirmation:
        return l10n.unconfirmed;

      case CigaretteStatus.scheduled:
        return l10n.cigaretteNumber(number);
    }
  }

  String? _statusSubtitle(AppLocalizations l10n) {
    switch (status) {
      case CigaretteStatus.smoked:
        return l10n.youSmokedIt;

      case CigaretteStatus.skipped:
        return l10n.youDidNotSmoke;
      case CigaretteStatus.pendingConfirmation:
        return l10n.reviewPastCigarette;

      case CigaretteStatus.scheduled:
        return null;
    }
  }

  bool get _hasDifferentActualTime {
    final actual = actualTime;
    return actual != null &&
        (actual.hour != plannedTime.hour ||
            actual.minute != plannedTime.minute);
  }

  String _formatTime() {
    return '${plannedTime.hour.toString().padLeft(2, '0')}:'
        '${plannedTime.minute.toString().padLeft(2, '0')}';
  }

  Future<void> _showActionModal(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final localizedNotes = PlannerAdvice.localize(l10n, notes);
    final action = await showModalBottomSheet<PlanEditAction>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.whatHappened,
                  style: Theme.of(context).textTheme.titleLarge,
                ),

                const SizedBox(height: 8),

                Text(
                  l10n.scheduledFor(_formatTime()),
                  style: Theme.of(context).textTheme.bodyMedium,
                ),

                if (_hasNotes) ...[
                  const SizedBox(height: 8),
                  Text(
                    l10n.suggestion,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    localizedNotes,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],

                const SizedBox(height: 16),

                _ActionTile(
                  icon: Icons.smoking_rooms,
                  title: l10n.smokedIt,
                  subtitle: l10n.smokedThisCigarette,
                  onTap: () {
                    Navigator.pop(context, PlanEditAction.smoked);
                  },
                ),

                _ActionTile(
                  icon: Icons.close,
                  title: l10n.didNotSmoke,
                  subtitle: l10n.choseNotToSmoke,
                  onTap: () {
                    Navigator.pop(context, PlanEditAction.skipped);
                  },
                ),
                _ActionTile(
                  icon: Icons.schedule_outlined,
                  title: l10n.delay15Minutes,
                  subtitle: l10n.delayPlanItemDescription,
                  onTap: () => Navigator.pop(context, PlanEditAction.delay15),
                ),
                _ActionTile(
                  icon: Icons.schedule_outlined,
                  title: l10n.delay30Minutes,
                  subtitle: l10n.delayPlanItemDescription,
                  onTap: () => Navigator.pop(context, PlanEditAction.delay30),
                ),
                _ActionTile(
                  icon: Icons.edit_calendar_outlined,
                  title: l10n.chooseNewTime,
                  subtitle: l10n.reschedulePlanItemDescription,
                  onTap: () =>
                      Navigator.pop(context, PlanEditAction.chooseTime),
                ),
              ],
            ),
          ),
        );
      },
    );

    if (action == null) {
      return;
    }
    if (!context.mounted) {
      return;
    }
    DateTime? updatedTime;
    if (action == PlanEditAction.chooseTime) {
      final navigator = Navigator.of(context);
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(plannedTime),
      );
      if (time == null || !navigator.mounted) {
        return;
      }
      updatedTime = DateTime(
        plannedTime.year,
        plannedTime.month,
        plannedTime.day,
        time.hour,
        time.minute,
      );
    }
    if (!context.mounted) {
      return;
    }
    final reason = action == PlanEditAction.smoked
        ? null
        : await _selectReason(context);
    if (!context.mounted) {
      return;
    }
    onAction?.call(
      PlanEditResult(action: action, reason: reason, plannedTime: updatedTime),
    );
  }

  Future<String?> _selectReason(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return showModalBottomSheet<String?>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.whyChangePlanItem,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              Text(
                l10n.reasonOptional,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 12),
              for (final reason in const [
                'busy',
                'craving',
                'social',
                'routine',
                'other',
              ])
                ListTile(
                  title: Text(_reasonLabel(l10n, reason)),
                  onTap: () => Navigator.pop(context, reason),
                ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(l10n.continueWithoutReason),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _reasonLabel(AppLocalizations l10n, String reason) {
    return switch (reason) {
      'busy' => l10n.planReasonBusy,
      'craving' => l10n.planReasonCraving,
      'social' => l10n.planReasonSocial,
      'routine' => l10n.planReasonRoutine,
      _ => l10n.other,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final localizedNotes = PlannerAdvice.localize(l10n, notes);
    final color = _statusColor(context);
    final isPending = status == CigaretteStatus.scheduled;
    final statusSubtitle = _statusSubtitle(l10n);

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
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(16),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: isPending ? () => _showActionModal(context) : null,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Theme.of(context).colorScheme.outlineVariant,
                      ),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // STATUS ICON
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: color.withAlpha(30),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(_statusIcon(), size: 19, color: color),
                        ),

                        const SizedBox(width: 12),

                        // TEXT
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _statusTitle(l10n),
                                style: Theme.of(context).textTheme.titleMedium
                                    ?.copyWith(fontWeight: FontWeight.w600),
                              ),
                              if (statusSubtitle != null) ...[
                                const SizedBox(height: 2),
                                Text(
                                  statusSubtitle,
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSurface
                                            .withAlpha(160),
                                      ),
                                ),
                              ],
                              if (_hasDifferentActualTime) ...[
                                const SizedBox(height: 2),
                                Text(
                                  l10n.actualAt(_formatTimeValue(actualTime!)),
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSurfaceVariant,
                                      ),
                                ),
                              ],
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
                                        localizedNotes,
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
  final Trigger? trigger;
  final String notes;
  final bool isLast;

  String _formatTime() {
    return '${smokedAt.hour.toString().padLeft(2, '0')}:'
        '${smokedAt.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    const color = AppColors.coral;
    final l10n = AppLocalizations.of(context)!;
    final trigger = this.trigger;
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
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: Theme.of(context).colorScheme.outlineVariant,
                  ),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 36,
                      height: 36,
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
                            l10n.unplannedCigarette,
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            trigger != null
                                ? l10n.triggerLabel(trigger.label(l10n))
                                : l10n.recordedOutsidePlan,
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

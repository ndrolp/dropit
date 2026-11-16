import 'package:dropit/core/models/planner_advice.dart';
import 'package:dropit/app/theme.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';
import 'package:dropit/features/plan/components/plan_timeline_row.dart';
import 'package:dropit/features/plan/plan_edit_action.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:dropit/domain/trigger.dart';
import 'package:flutter/material.dart';

class CigaretteListItem extends StatelessWidget {
  final int number;
  final DateTime plannedTime;
  final DateTime? actualTime;
  final RailConnector above;
  final RailConnector below;

  /// Whether this is the Next cigarette.
  final bool isNext;
  final ValueChanged<PlanEditResult>? onAction;
  final CigaretteStatus status;
  final String? notes;

  const CigaretteListItem({
    super.key,
    required this.number,
    required this.plannedTime,
    this.actualTime,
    required this.above,
    required this.below,
    this.isNext = false,
    required this.status,
    this.notes,
    this.onAction,
  });

  bool get _hasNotes => notes?.trim().isNotEmpty ?? false;

  StatusTone _statusTone(BuildContext context) {
    final colors = StatusColors.of(context);
    return switch (status) {
      CigaretteStatus.smoked => colors.smoked,
      CigaretteStatus.skipped => colors.skipped,
      CigaretteStatus.pendingConfirmation => colors.pending,
      CigaretteStatus.scheduled => colors.scheduled,
    };
  }

  String _formatTimeValue(DateTime value) =>
      '${value.hour.toString().padLeft(2, '0')}:${value.minute.toString().padLeft(2, '0')}';

  IconData _statusIcon() {
    switch (status) {
      case CigaretteStatus.smoked:
        return Icons.smoking_rooms_rounded;

      case CigaretteStatus.skipped:
        return Icons.check_rounded;
      case CigaretteStatus.pendingConfirmation:
        return Icons.question_mark_rounded;

      case CigaretteStatus.scheduled:
        return Icons.schedule_rounded;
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
                  tone: StatusColors.of(context).smoked,
                  icon: Icons.smoking_rooms_rounded,
                  title: l10n.smokedIt,
                  subtitle: l10n.smokedThisCigarette,
                  onTap: () {
                    Navigator.pop(context, PlanEditAction.smoked);
                  },
                ),

                _ActionTile(
                  tone: StatusColors.of(context).skipped,
                  icon: Icons.check_rounded,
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
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final localizedNotes = PlannerAdvice.localize(l10n, notes);
    final tone = _statusTone(context);
    final isPending = status == CigaretteStatus.scheduled;
    final statusSubtitle = _statusSubtitle(l10n);

    return PlanTimelineRow(
      time: _formatTime(),
      tone: tone,
      icon: _statusIcon(),
      above: above,
      below: below,
      highlighted: isNext,
      emphasiseTime: !isPending,
      onTap: isPending ? () => _showActionModal(context) : null,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        _statusTitle(l10n),
                        style: theme.textTheme.titleMedium,
                      ),
                    ),
                    if (isNext) ...[
                      const SizedBox(width: 8),
                      StatusPill(label: l10n.next, tone: tone),
                    ],
                  ],
                ),
                if (statusSubtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(statusSubtitle, style: theme.textTheme.bodySmall),
                ],
                if (_hasDifferentActualTime) ...[
                  const SizedBox(height: 2),
                  Text(
                    l10n.actualAt(_formatTimeValue(actualTime!)),
                    style: theme.textTheme.bodySmall,
                  ),
                ],
                if (_hasNotes) ...[
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainer,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.lightbulb_outline_rounded,
                          size: 14,
                          color: colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            localizedNotes,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (isPending)
            Icon(
              Icons.chevron_right_rounded,
              color: colorScheme.onSurfaceVariant,
            ),
        ],
      ),
    );
  }
}

/// A small rounded label in a status tone: pastel fill, tonal border, dark
/// ink.
class StatusPill extends StatelessWidget {
  const StatusPill({super.key, required this.label, required this.tone});

  final String label;
  final StatusTone tone;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: tone.fill,
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: tone.border),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall
            ?.copyWith(color: tone.ink, fontWeight: FontWeight.w700),
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final StatusTone? tone;

  const _ActionTile({
    this.tone,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tone = this.tone ?? StatusColors.of(context).scheduled;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: theme.colorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 2,
          ),
          leading: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: tone.fill,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: tone.border),
            ),
            child: Icon(icon, color: tone.ink, size: 20),
          ),
          title: Text(title, style: theme.textTheme.titleSmall),
          subtitle: Text(subtitle, style: theme.textTheme.bodySmall),
          onTap: onTap,
        ),
      ),
    );
  }
}

class UnplannedSmokingEventListItem extends StatelessWidget {
  const UnplannedSmokingEventListItem({
    super.key,
    required this.smokedAt,
    required this.trigger,
    required this.notes,
    required this.above,
    required this.below,
  });

  final DateTime smokedAt;
  final Trigger? trigger;
  final String notes;
  final RailConnector above;
  final RailConnector below;

  String _formatTime() {
    return '${smokedAt.hour.toString().padLeft(2, '0')}:'
        '${smokedAt.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tone = StatusColors.of(context).unplanned;
    final l10n = AppLocalizations.of(context)!;
    final trigger = this.trigger;
    final hasNotes = notes.trim().isNotEmpty;

    return PlanTimelineRow(
      time: _formatTime(),
      tone: tone,
      icon: Icons.priority_high_rounded,
      above: above,
      below: below,
      emphasiseTime: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.unplannedCigarette, style: theme.textTheme.titleMedium),
          const SizedBox(height: 2),
          Text(
            trigger != null
                ? l10n.triggerLabel(trigger.label(l10n))
                : l10n.recordedOutsidePlan,
            style: theme.textTheme.bodySmall,
          ),
          if (hasNotes) ...[
            const SizedBox(height: 4),
            Text(
              notes,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall,
            ),
          ],
        ],
      ),
    );
  }
}

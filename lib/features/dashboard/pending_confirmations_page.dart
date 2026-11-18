import 'package:dropit/app/theme.dart';
import 'package:dropit/core/components/page_loading_placeholder.dart';
import 'package:dropit/core/components/tone_badge.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/domain/live_providers.dart';
import 'package:dropit/domain/smoking_tracker.dart';
import 'package:dropit/domain/smoking_tracker_provider.dart';
import 'package:dropit/database/tables/planned_cigarette.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

const _smokedIcon = Icons.smoking_rooms_rounded;
const _notSmokedIcon = Icons.smoke_free_rounded;

/// The theme's full-width outlined button, narrowed to sit two in a row
/// and coloured by the status it resolves to.
ButtonStyle _bulkStyle(StatusTone tone) => OutlinedButton.styleFrom(
  foregroundColor: tone.ink,
  backgroundColor: tone.fill,
  side: BorderSide(color: tone.border, width: 1.2),
  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
);

class PendingConfirmationsPage extends ConsumerStatefulWidget {
  const PendingConfirmationsPage({super.key});

  @override
  ConsumerState<PendingConfirmationsPage> createState() =>
      _PendingConfirmationsPageState();
}

class _PendingConfirmationsPageState
    extends ConsumerState<PendingConfirmationsPage> {
  bool _resolving = false;

  Future<void> _resolve(
    Iterable<PlannedCigaretteData> cigarettes,
    CigaretteStatus status,
  ) async {
    if (_resolving) {
      return;
    }
    setState(() => _resolving = true);
    try {
      await ref
          .read(smokingTrackerProvider)
          .resolveAll(
            cigarettes.map((cigarette) => cigarette.id),
            status == CigaretteStatus.smoked ? const Smoked() : const Skipped(),
          );
    } on Exception catch (error, stackTrace) {
      debugPrint('Error resolving pending cigarette confirmations: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.reviewSaveError),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _resolving = false);
      }
    }
  }

  /// Resolves several Pending confirmations at once, after asking.
  Future<void> _confirmBulk(
    List<PlannedCigaretteData> cigarettes,
    CigaretteStatus status,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final action = status == CigaretteStatus.smoked
        ? l10n.cigaretteSmoked
        : l10n.cigaretteSkipped;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.confirmAll),
        content: Text(l10n.bulkConfirm(cigarettes.length, action)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.confirm),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await _resolve(cigarettes, status);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final status = StatusColors.of(context);
    final pending = ref.watch(pendingConfirmationsProvider);
    if (!pending.hasValue) {
      return const Scaffold(body: PageLoadingPlaceholder());
    }
    final cigarettes = pending.requireValue;
    final days = _byDay(cigarettes);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.reviewPastDays)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: ToneBadge(
              icon: Icons.history_toggle_off_outlined,
              tone: status.pending,
              size: 48,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            l10n.completeHistory,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.completeHistoryDescription,
            style: theme.textTheme.bodyMedium,
          ),
          if (cigarettes.isEmpty) ...[
            const SizedBox(height: 48),
            Center(child: Text(l10n.noneToReview)),
          ] else ...[
            const SizedBox(height: 16),
            Wrap(
              spacing: 16,
              runSpacing: 8,
              children: [
                _LegendItem(
                  icon: _smokedIcon,
                  tone: status.smoked,
                  label: l10n.smokedIt,
                ),
                _LegendItem(
                  icon: _notSmokedIcon,
                  tone: status.skipped,
                  label: l10n.didNotSmoke,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    style: _bulkStyle(status.smoked),
                    onPressed: _resolving
                        ? null
                        : () =>
                              _confirmBulk(cigarettes, CigaretteStatus.smoked),
                    icon: const Icon(_smokedIcon, size: 18),
                    label: Text(
                      l10n.markAllSmoked,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    style: _bulkStyle(status.skipped),
                    onPressed: _resolving
                        ? null
                        : () =>
                              _confirmBulk(cigarettes, CigaretteStatus.skipped),
                    icon: const Icon(_notSmokedIcon, size: 18),
                    label: Text(
                      l10n.markAllSkipped,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
            for (final (day, ofDay) in days) ...[
              const SizedBox(height: 28),
              _ReviewDay(
                key: ValueKey('review-day-${day.year}-${day.month}-${day.day}'),
                day: day,
                cigarettes: ofDay,
                resolving: _resolving,
                onResolve: _resolve,
                onResolveDay: (status) => _confirmBulk(ofDay, status),
              ),
            ],
          ],
        ],
      ),
    );
  }
}

/// Pending confirmations per calendar day, newest day first and each
/// day's cigarettes in time order.
List<(DateTime, List<PlannedCigaretteData>)> _byDay(
  List<PlannedCigaretteData> cigarettes,
) {
  final days = <DateTime, List<PlannedCigaretteData>>{};
  for (final cigarette in cigarettes) {
    final t = cigarette.plannedTime;
    days.putIfAbsent(DateTime(t.year, t.month, t.day), () => []).add(cigarette);
  }
  final ordered = days.keys.toList()..sort((a, b) => b.compareTo(a));
  return [
    for (final day in ordered)
      (day, days[day]!..sort((a, b) => a.plannedTime.compareTo(b.plannedTime))),
  ];
}

class _ReviewDay extends StatelessWidget {
  const _ReviewDay({
    super.key,
    required this.day,
    required this.cigarettes,
    required this.resolving,
    required this.onResolve,
    required this.onResolveDay,
  });

  final DateTime day;
  final List<PlannedCigaretteData> cigarettes;
  final bool resolving;
  final void Function(List<PlannedCigaretteData>, CigaretteStatus) onResolve;
  final ValueChanged<CigaretteStatus> onResolveDay;

  static const _tileWidth = 96.0;
  static const _gap = 8.0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final status = StatusColors.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    MaterialLocalizations.of(context).formatFullDate(day),
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    l10n.reviewDayCount(cigarettes.length),
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            _ChoiceButton(
              icon: _smokedIcon,
              tone: status.smoked,
              tooltip: l10n.markDaySmoked,
              onPressed: resolving
                  ? null
                  : () => onResolveDay(CigaretteStatus.smoked),
            ),
            const SizedBox(width: 6),
            _ChoiceButton(
              icon: _notSmokedIcon,
              tone: status.skipped,
              tooltip: l10n.markDaySkipped,
              onPressed: resolving
                  ? null
                  : () => onResolveDay(CigaretteStatus.skipped),
            ),
          ],
        ),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns =
                ((constraints.maxWidth + _gap) / (_tileWidth + _gap))
                    .floor()
                    .clamp(2, 8);
            final width =
                (constraints.maxWidth - _gap * (columns - 1)) / columns;
            return Wrap(
              spacing: _gap,
              runSpacing: _gap,
              children: [
                for (final cigarette in cigarettes)
                  SizedBox(
                    width: width,
                    child: _ReviewTile(
                      cigarette: cigarette,
                      resolving: resolving,
                      onResolve: (status) => onResolve([cigarette], status),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

/// One Pending confirmation: its planned time and a choice between
/// smoked and not smoked.
class _ReviewTile extends StatelessWidget {
  const _ReviewTile({
    required this.cigarette,
    required this.resolving,
    required this.onResolve,
  });

  final PlannedCigaretteData cigarette;
  final bool resolving;
  final ValueChanged<CigaretteStatus> onResolve;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final status = StatusColors.of(context);
    final time = MaterialLocalizations.of(context)
        .formatTimeOfDay(TimeOfDay.fromDateTime(cigarette.plannedTime));

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.cardTheme.color ?? theme.colorScheme.surface,
        border: Border.all(color: theme.colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(6, 10, 6, 8),
        child: Column(
          children: [
            Text(
              time,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _ChoiceButton(
                  icon: _smokedIcon,
                  tone: status.smoked,
                  tooltip: l10n.smokedIt,
                  onPressed: resolving
                      ? null
                      : () => onResolve(CigaretteStatus.smoked),
                ),
                const SizedBox(width: 6),
                _ChoiceButton(
                  icon: _notSmokedIcon,
                  tone: status.skipped,
                  tooltip: l10n.didNotSmoke,
                  onPressed: resolving
                      ? null
                      : () => onResolve(CigaretteStatus.skipped),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ChoiceButton extends StatelessWidget {
  const _ChoiceButton({
    required this.icon,
    required this.tone,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final StatusTone tone;
  final String tooltip;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: tone.fill,
        shape: CircleBorder(side: BorderSide(color: tone.border)),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onPressed,
          child: SizedBox.square(
            dimension: 36,
            child: Icon(icon, size: 20, color: tone.ink),
          ),
        ),
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({
    required this.icon,
    required this.tone,
    required this.label,
  });

  final IconData icon;
  final StatusTone tone;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ExcludeSemantics(
          child: ToneBadge(icon: icon, tone: tone, size: 28),
        ),
        const SizedBox(width: 8),
        Text(label, style: Theme.of(context).textTheme.labelLarge),
      ],
    );
  }
}

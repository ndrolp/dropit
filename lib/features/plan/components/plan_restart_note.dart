import 'package:dropit/app/theme.dart';
import 'package:dropit/domain/today_snapshot.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

/// A Plan restart on the plan screen: tomorrow's target once the user has
/// started one, or the suggestion to start one after repeated Lapse days
/// (docs/adr/0004). Empty otherwise.
class PlanRestartNote extends StatelessWidget {
  const PlanRestartNote({
    super.key,
    required this.today,
    required this.onRestart,
  });

  final TodaySnapshot? today;
  final VoidCallback onRestart;

  @override
  Widget build(BuildContext context) {
    final today = this.today;
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;
    if (today?.restartTarget case final target?) {
      final tone = Pastels.of(context).lavender;
      return _Note(
        tone: tone,
        icon: Icons.restart_alt_rounded,
        child: Text(
          l10n.planRestartTomorrow(target),
          style: textTheme.bodySmall?.copyWith(color: tone.ink),
        ),
      );
    }
    if (today == null || !today.suggestsPlanRestart) {
      return const SizedBox.shrink();
    }
    final tone = Pastels.of(context).sky;
    return _Note(
      tone: tone,
      icon: Icons.restart_alt_rounded,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.planRestartSuggestionTitle,
            style: textTheme.titleSmall?.copyWith(color: tone.ink),
          ),
          const SizedBox(height: 2),
          Text(
            l10n.planRestartSuggestion,
            style: textTheme.bodySmall?.copyWith(color: tone.ink),
          ),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton(
              onPressed: onRestart,
              style: TextButton.styleFrom(foregroundColor: tone.ink),
              child: Text(l10n.planRestart),
            ),
          ),
        ],
      ),
    );
  }
}

class _Note extends StatelessWidget {
  const _Note({required this.tone, required this.icon, required this.child});

  final StatusTone tone;
  final IconData icon;
  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.fromLTRB(12, 10, 12, 4),
    decoration: BoxDecoration(
      color: tone.fill,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: tone.border),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Icon(icon, size: 16, color: tone.ink),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: child,
          ),
        ),
      ],
    ),
  );
}

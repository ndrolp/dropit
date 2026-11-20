import 'package:dropit/app/theme.dart';
import 'package:dropit/core/models/daily_plan_taper.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

/// Lets the user choose their Goal: Quit, or Reduce to N a day (see
/// **Goal** in GLOSSARY.md). Used in onboarding and on the Goals page.
class GoalPicker extends StatefulWidget {
  const GoalPicker({super.key, required this.goal, required this.onChanged});

  final Goal goal;
  final ValueChanged<Goal> onChanged;

  /// The N first offered when switching to Reduce.
  static const defaultReduceTo = 5;
  static const maxReduceTo = 60;

  @override
  State<GoalPicker> createState() => _GoalPickerState();
}

class _GoalPickerState extends State<GoalPicker> {
  /// The last N chosen, kept while Quit is selected.
  late int _reduceTo = widget.goal.isQuit
      ? GoalPicker.defaultReduceTo
      : widget.goal.cigarettesPerDay;

  void _choose(bool? reduce) {
    if (reduce == null) return;
    widget.onChanged(reduce ? Goal.reduceTo(_reduceTo) : const Goal.quit());
  }

  void _setReduceTo(int count) {
    setState(() => _reduceTo = count.clamp(1, GoalPicker.maxReduceTo));
    widget.onChanged(Goal.reduceTo(_reduceTo));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final tone = Pastels.of(context).peach;
    final reduce = !widget.goal.isQuit;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.flag_outlined, color: tone.ink, size: 20),
            const SizedBox(width: 8),
            Text(l10n.goal, style: theme.textTheme.titleMedium),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          l10n.goalDescription,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: RadioGroup<bool>(
            groupValue: reduce,
            onChanged: _choose,
            child: Column(
              children: [
                RadioListTile<bool>(
                  value: false,
                  title: Text(l10n.goalQuit),
                  subtitle: Text(l10n.goalQuitDescription),
                ),
                RadioListTile<bool>(
                  value: true,
                  title: Text(l10n.goalReduce),
                  subtitle: Text(l10n.goalReduceDescription),
                ),
                if (reduce)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        color: tone.fill,
                        border: Border.all(color: tone.border),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          IconButton(
                            tooltip: l10n.goalFewer,
                            color: tone.ink,
                            onPressed: _reduceTo > 1
                                ? () => _setReduceTo(_reduceTo - 1)
                                : null,
                            icon: const Icon(Icons.remove_rounded),
                          ),
                          Expanded(
                            child: Text(
                              l10n.goalReduceTo(_reduceTo),
                              textAlign: TextAlign.center,
                              style: theme.textTheme.titleSmall?.copyWith(
                                color: tone.ink,
                              ),
                            ),
                          ),
                          IconButton(
                            tooltip: l10n.goalMore,
                            color: tone.ink,
                            onPressed: _reduceTo < GoalPicker.maxReduceTo
                                ? () => _setReduceTo(_reduceTo + 1)
                                : null,
                            icon: const Icon(Icons.add_rounded),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

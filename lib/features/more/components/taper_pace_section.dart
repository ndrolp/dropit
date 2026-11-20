import 'package:dropit/app/theme.dart';
import 'package:dropit/core/models/daily_plan_taper.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/domain/smoking_tracker_provider.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Lets the user choose their Taper pace; a choice is saved right away and
/// applies from the next Daily plan on.
class TaperPaceSection extends ConsumerStatefulWidget {
  const TaperPaceSection({super.key});

  @override
  ConsumerState<TaperPaceSection> createState() => _TaperPaceSectionState();
}

class _TaperPaceSectionState extends ConsumerState<TaperPaceSection> {
  TaperPace? _pace;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final profile = await ref
        .read(databaseProvider)
        .userProfileDao
        .getLastUserProfile();
    if (mounted && profile != null) {
      setState(() => _pace = TaperPace.fromName(profile.taperPace));
    }
  }

  Future<void> _choose(TaperPace? pace) async {
    if (pace == null) return;
    setState(() => _pace = pace);
    await ref.read(smokingTrackerProvider).changeTaperPace(pace);
  }

  @override
  Widget build(BuildContext context) {
    final pace = _pace;
    if (pace == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final tone = Pastels.of(context).mint;
    String label(TaperPace pace) => switch (pace) {
      TaperPace.gentle => l10n.taperPaceGentle,
      TaperPace.normal => l10n.taperPaceNormal,
      TaperPace.fast => l10n.taperPaceFast,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.trending_down_rounded, color: tone.ink, size: 20),
            const SizedBox(width: 8),
            Text(l10n.taperPace, style: theme.textTheme.titleMedium),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          l10n.taperPaceDescription,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: RadioGroup<TaperPace>(
            groupValue: pace,
            onChanged: _choose,
            child: Column(
              children: [
                for (final option in TaperPace.values)
                  RadioListTile<TaperPace>(
                    value: option,
                    title: Text(label(option)),
                    subtitle: Text(
                      l10n.taperPaceStepsAfter(option.onTargetDaysPerStep),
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

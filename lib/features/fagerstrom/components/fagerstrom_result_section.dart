import 'package:dropit/app/theme.dart';
import 'package:flutter/material.dart';
import 'package:dropit/l10n/app_localizations.dart';

class FagerstromResultSection extends StatelessWidget {
  final int score;
  final VoidCallback onFinish;

  const FagerstromResultSection({
    super.key,
    required this.score,
    required this.onFinish,
  });

  String dependencyLevel(AppLocalizations l10n) {
    if (score <= 2) {
      return l10n.dependencyVeryLow;
    } else if (score <= 4) {
      return l10n.dependencyLow;
    } else if (score == 5) {
      return l10n.dependencyModerate;
    } else if (score <= 7) {
      return l10n.dependencyHigh;
    } else {
      return l10n.dependencyVeryHigh;
    }
  }

  /// Low dependence reads as mint, moderate as butter, high as peach.
  StatusTone _tone(BuildContext context) {
    final pastels = Pastels.of(context);
    if (score <= 4) return pastels.mint;
    if (score == 5) return pastels.butter;
    return pastels.peach;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final tone = _tone(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Spacer(),
        Align(
          child: Container(
            width: 64,
            height: 64,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Pastels.of(context).lavender.fill,
              shape: BoxShape.circle,
              border: Border.all(color: Pastels.of(context).lavender.border),
            ),
            child: Icon(
              Icons.celebration_outlined,
              color: Pastels.of(context).lavender.ink,
              size: 30,
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          l10n.testCompleted,
          style: theme.textTheme.headlineMedium,
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: 32),

        Align(
          child: SizedBox.square(
            dimension: 148,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox.expand(
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: score / 10),
                    duration: const Duration(milliseconds: 900),
                    curve: Curves.easeOutCubic,
                    builder: (context, value, _) => CircularProgressIndicator(
                      value: value,
                      strokeWidth: 10,
                      strokeCap: StrokeCap.round,
                      color: tone.solid,
                      backgroundColor: tone.fill,
                    ),
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('$score', style: theme.textTheme.displayLarge),
                    Text(
                      l10n.pointsOutOfTen,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 24),

        Align(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: tone.fill,
              borderRadius: BorderRadius.circular(99),
              border: Border.all(color: tone.border),
            ),
            child: Text(
              dependencyLevel(l10n),
              style: theme.textTheme.titleMedium?.copyWith(color: tone.ink),
            ),
          ),
        ),

        const SizedBox(height: 16),

        Text(
          l10n.dependencyDescription(dependencyLevel(l10n).toLowerCase()),
          style: theme.textTheme.bodyLarge?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),

        const Spacer(),

        FilledButton(onPressed: onFinish, child: Text(l10n.finish)),
      ],
    );
  }
}

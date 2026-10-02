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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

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
              color: theme.colorScheme.primaryContainer,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.celebration_outlined,
              color: theme.colorScheme.onPrimaryContainer,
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

        Text(
          '$score',
          style: theme.textTheme.displayLarge,
          textAlign: TextAlign.center,
        ),

        Text(
          l10n.pointsOutOfTen,
          style: theme.textTheme.bodyLarge,
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: 24),

        Text(
          dependencyLevel(l10n),
          style: theme.textTheme.headlineSmall,
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: 16),

        Text(
          l10n.dependencyDescription(dependencyLevel(l10n).toLowerCase()),
          style: theme.textTheme.bodyLarge,
          textAlign: TextAlign.center,
        ),

        const Spacer(),

        FilledButton(onPressed: onFinish, child: Text(l10n.finish)),
      ],
    );
  }
}

import 'package:dropit/app/theme.dart';
import 'package:dropit/core/components/tone_badge.dart';
import 'package:flutter/material.dart';
import 'package:dropit/l10n/app_localizations.dart';

class WelcomeSection extends StatelessWidget {
  const WelcomeSection({super.key, required this.onStartPressed});

  final VoidCallback onStartPressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Spacer(),
        Row(
          children: [
            ToneBadge(
              icon: Icons.smoke_free_outlined,
              tone: Pastels.of(context).mint,
              size: 60,
            ),
            const SizedBox(width: 10),
            for (final tone in [
              Pastels.of(context).peach,
              Pastels.of(context).butter,
              Pastels.of(context).lavender,
            ]) ...[
              Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  color: tone.fill,
                  shape: BoxShape.circle,
                  border: Border.all(color: tone.border),
                ),
              ),
              const SizedBox(width: 6),
            ],
          ],
        ),
        const SizedBox(height: 24),
        Text(
          l10n.welcomeTitle,
          style: Theme.of(context).textTheme.displayMedium
              ?.copyWith(fontWeight: FontWeight.w700, height: 1.1),
        ),
        const SizedBox(height: 16),
        Text(
          l10n.welcomeDescription,
          style: Theme.of(context).textTheme.bodyLarge
              ?.copyWith(color: colorScheme.onSurfaceVariant),
        ),
        const Spacer(),
        Text(
          l10n.welcomeDuration,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: onStartPressed,
            child: Text(l10n.welcomeCta),
          ),
        ),
        const SizedBox(height: 8),
        Center(
          child: Text(
            l10n.welcomeSupport,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
        const Spacer(),
      ],
    );
  }
}

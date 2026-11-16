import 'package:dropit/app/theme.dart';
import 'package:flutter/material.dart';
import 'package:dropit/l10n/app_localizations.dart';

class OnboardingLoadingView extends StatelessWidget {
  const OnboardingLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(
                color: Pastels.of(context).mint.fill,
                shape: BoxShape.circle,
                border: Border.all(color: Pastels.of(context).mint.border),
              ),
              child: Icon(
                Icons.smoke_free_outlined,
                size: 44,
                color: Pastels.of(context).mint.ink,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              l10n.loadingProgress,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.loadingDescription,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 28),
            Container(
              width: 144,
              height: 8,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

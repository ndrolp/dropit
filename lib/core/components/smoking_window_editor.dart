import 'package:dropit/core/components/custom_time_field.dart';
import 'package:dropit/core/models/smoking_window.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

/// Edits the user's Smoking window as first and last cigarette times; used
/// by onboarding and profile settings. Saving goes through
/// `SmokingTracker.saveProfile`, which rejects an invalid window; show that
/// with [showInvalid].
class SmokingWindowEditor extends StatelessWidget {
  const SmokingWindowEditor({
    super.key,
    required this.window,
    required this.onChanged,
  });

  final SmokingWindow window;
  final ValueChanged<SmokingWindow> onChanged;

  /// Tells the user the last cigarette must come after the first.
  static void showInvalid(
    ScaffoldMessengerState messenger,
    AppLocalizations l10n,
  ) => messenger.showSnackBar(
    SnackBar(content: Text(l10n.smokingWindowInvalid)),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.smokingWindowDescription,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 12),
        CustomTimeField(
          label: l10n.firstCigaretteTime,
          selectedTime: window.firstTime,
          onChanged: (time) => onChanged(window.copyWith(firstTime: time)),
        ),
        const SizedBox(height: 16),
        CustomTimeField(
          label: l10n.lastCigaretteTime,
          selectedTime: window.lastTime,
          onChanged: (time) => onChanged(window.copyWith(lastTime: time)),
        ),
      ],
    );
  }
}

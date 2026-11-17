import 'package:dropit/app/theme.dart';
import 'package:dropit/core/components/tone_badge.dart';
import 'package:drift/drift.dart' as drift;
import 'package:dropit/core/components/custom_text_field.dart';
import 'package:dropit/core/components/custom_time_field.dart';
import 'package:dropit/core/models/currency.dart';
import 'package:dropit/core/models/smoking_window.dart';
import 'package:dropit/database/database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dropit/l10n/app_localizations.dart';

class UserDataRecollectionSection extends ConsumerStatefulWidget {
  const new({super.key, required this.onNextPressed});

  final VoidCallback onNextPressed;

  @override
  ConsumerState<UserDataRecollectionSection> createState() =>
      _UserDataRecollectionSectionState();
}

class _UserDataRecollectionSectionState
    extends ConsumerState<UserDataRecollectionSection> {
  final cigarettesPerDayController = TextEditingController();
  final pricePerPackController = TextEditingController();
  final cigarettesPerPackController = TextEditingController();
  String _currencyCode = 'EUR';
  SmokingWindow _window = SmokingWindow.defaultWindow;

  @override
  void dispose() {
    cigarettesPerDayController.dispose();
    pricePerPackController.dispose();
    cigarettesPerPackController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final db = ref.read(databaseProvider);
    final l10n = AppLocalizations.of(context)!;
    return ListView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        _OnboardingStepIcon(icon: Icons.person_outline),
        const SizedBox(height: 16),
        Text(
          l10n.profileTitle,
          style: Theme.of(context).textTheme.headlineSmall
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        Text(
          l10n.profileDescription,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 28),
        CustomTextField(
          controller: cigarettesPerDayController,
          label: l10n.cigarettesPerDay,
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 16),
        CustomTextField(
          controller: pricePerPackController,
          label: l10n.pricePerPack,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<String>(
          initialValue: _currencyCode,
          decoration: InputDecoration(labelText: l10n.currency),
          items: [
            for (final code in currencyCodes)
              DropdownMenuItem(value: code, child: Text(code)),
          ],
          onChanged: (value) {
            if (value != null) setState(() => _currencyCode = value);
          },
        ),
        const SizedBox(height: 16),
        CustomTextField(
          controller: cigarettesPerPackController,
          label: l10n.cigarettesPerPack,
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 28),
        Text(
          l10n.smokingWindowDescription,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 12),
        CustomTimeField(
          label: l10n.firstCigaretteTime,
          selectedTime: _timeOf(_window.firstMinute),
          onChanged: (time) => setState(
            () => _window = SmokingWindow(
              firstMinute: time.hour * 60 + time.minute,
              lastMinute: _window.lastMinute,
            ),
          ),
        ),
        const SizedBox(height: 16),
        CustomTimeField(
          label: l10n.lastCigaretteTime,
          selectedTime: _timeOf(_window.lastMinute),
          onChanged: (time) => setState(
            () => _window = SmokingWindow(
              firstMinute: _window.firstMinute,
              lastMinute: time.hour * 60 + time.minute,
            ),
          ),
        ),
        const SizedBox(height: 28),
        FilledButton(
          onPressed: () async {
            final messenger = ScaffoldMessenger.of(context);
            final cigarettesPerDay = int.tryParse(
              cigarettesPerDayController.text.trim(),
            );

            final pricePerPack = double.tryParse(
              pricePerPackController.text.trim(),
            );

            final cigarettesPerPack = int.tryParse(
              cigarettesPerPackController.text.trim(),
            );

            // Check parsing errors
            if (cigarettesPerDay == null ||
                pricePerPack == null ||
                cigarettesPerPack == null) {
              messenger.showSnackBar(
                SnackBar(content: Text(l10n.enterValidValues)),
              );

              return;
            }

            final window = _window;
            if (!window.isValid) {
              messenger.showSnackBar(
                SnackBar(content: Text(l10n.smokingWindowInvalid)),
              );
              return;
            }

            try {
              await db.userProfileDao.insertUserProfile(
                UserProfileCompanion(
                  cigarettesPerDay: drift.Value(cigarettesPerDay),
                  pricePerPack: drift.Value(pricePerPack),
                  currencyCode: drift.Value(_currencyCode),
                  cigarettesPerPack: drift.Value(cigarettesPerPack),
                  firstCigaretteMinute: drift.Value(window.firstMinute),
                  lastCigaretteMinute: drift.Value(window.lastMinute),
                ),
              );

              if (!mounted) return;

              widget.onNextPressed();
            } catch (e, stackTrace) {
              debugPrint('Failed to insert user profile: $e');
              debugPrintStack(stackTrace: stackTrace);

              if (!mounted) return;

              messenger.showSnackBar(
                SnackBar(content: Text(l10n.saveProfileError)),
              );
            }
          },
          child: Text(l10n.continueLabel),
        ),
      ],
    );
  }
}

TimeOfDay _timeOf(int minuteOfDay) =>
    TimeOfDay(hour: minuteOfDay ~/ 60, minute: minuteOfDay % 60);

class _OnboardingStepIcon extends StatelessWidget {
  const _OnboardingStepIcon({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    // Aligned so a stretching parent Column can't widen it into a bar.
    return Align(
      alignment: Alignment.centerLeft,
      child: ToneBadge(icon: icon, tone: Pastels.of(context).mint, size: 48),
    );
  }
}

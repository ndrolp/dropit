import 'package:dropit/app/locale.dart';
import 'package:dropit/core/components/custom_time_field.dart';
import 'package:dropit/core/components/page_loading_placeholder.dart';
import 'package:dropit/core/models/currency.dart';
import 'package:dropit/core/models/smoking_window.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/app/theme.dart';
import 'package:dropit/core/services/plan_notification_service.dart';
import 'package:dropit/domain/smoking_tracker_provider.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:drift/drift.dart' as drift;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProfileSettingsPage extends ConsumerStatefulWidget {
  const ProfileSettingsPage({super.key});

  @override
  ConsumerState<ProfileSettingsPage> createState() =>
      _ProfileSettingsPageState();
}

class _ProfileSettingsPageState extends ConsumerState<ProfileSettingsPage> {
  final _cigarettes = TextEditingController();
  final _price = TextEditingController();
  final _perPack = TextEditingController();
  SmokingWindow _window = SmokingWindow.defaultWindow;
  String _currencyCode = 'EUR';
  UserProfileData? _profile;
  bool _loading = true;
  bool _saving = false;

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
    if (!mounted) return;
    setState(() {
      _profile = profile;
      _cigarettes.text = profile?.cigarettesPerDay.toString() ?? '';
      _price.text = profile?.pricePerPack.toString() ?? '';
      _perPack.text = profile?.cigarettesPerPack.toString() ?? '';
      _window = profile?.smokingWindow ?? SmokingWindow.defaultWindow;
      _currencyCode = profile?.currencyCode ?? 'EUR';
      _loading = false;
    });
  }

  Future<void> _save() async {
    final cigarettes = int.tryParse(_cigarettes.text.trim());
    final price = double.tryParse(_price.text.trim());
    final perPack = int.tryParse(_perPack.text.trim());
    if (cigarettes == null ||
        cigarettes <= 0 ||
        price == null ||
        price < 0 ||
        perPack == null ||
        perPack <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.enterValidValues)),
      );
      return;
    }
    final window = _window;
    if (!window.isValid) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.smokingWindowInvalid),
        ),
      );
      return;
    }
    setState(() => _saving = true);
    final database = ref.read(databaseProvider);
    try {
      final profile = _profile;
      if (profile == null) {
        await database.userProfileDao.insertUserProfile(
          UserProfileCompanion(
            cigarettesPerDay: drift.Value(cigarettes),
            pricePerPack: drift.Value(price),
            currencyCode: drift.Value(_currencyCode),
            cigarettesPerPack: drift.Value(perPack),
          ),
        );
      } else {
        await database.userProfileDao.updateUserProfile(
          profile.copyWith(
            cigarettesPerDay: cigarettes,
            pricePerPack: price,
            currencyCode: _currencyCode,
            cigarettesPerPack: perPack,
          ),
        );
      }
      // Reschedules today's remaining Scheduled cigarettes inside it.
      if (profile == null || window != profile.smokingWindow) {
        await ref.read(smokingTrackerProvider).changeSmokingWindow(window);
      }
      if (mounted) {
        Navigator.pop(context, true);
      }
    } on Exception catch (error, stackTrace) {
      debugPrint('Error saving profile settings: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.saveProfileError),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  @override
  void dispose() {
    _cigarettes.dispose();
    _price.dispose();
    _perPack.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (_loading) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.profile)),
        body: const PageLoadingPlaceholder(showHeader: false),
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text(l10n.profile)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(l10n.profileSettingsDescription),
          const SizedBox(height: 20),
          _NumberField(controller: _cigarettes, label: l10n.cigarettesPerDay),
          _NumberField(
            controller: _price,
            label: l10n.pricePerPack,
            decimal: true,
          ),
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
          _NumberField(controller: _perPack, label: l10n.cigarettesPerPack),
          Text(l10n.smokingWindowDescription),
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
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _saving ? null : _save,
            child: Text(_saving ? l10n.saving : l10n.saveChanges),
          ),
        ],
      ),
    );
  }
}

TimeOfDay _timeOf(int minuteOfDay) =>
    TimeOfDay(hour: minuteOfDay ~/ 60, minute: minuteOfDay % 60);

class GoalsSettingsPage extends ConsumerStatefulWidget {
  const GoalsSettingsPage({super.key});
  @override
  ConsumerState<GoalsSettingsPage> createState() => _GoalsSettingsPageState();
}

class _GoalsSettingsPageState extends ConsumerState<GoalsSettingsPage> {
  UserProfileData? _profile;
  DateTime? _targetDate;
  bool _loading = true;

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
    if (mounted) {
      setState(() {
        _profile = profile;
        _targetDate = profile?.targetDate;
        _loading = false;
      });
    }
  }

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _targetDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(DateTime.now().year + 10),
    );
    if (date != null && mounted) {
      setState(() => _targetDate = date);
    }
  }

  Future<void> _save() async {
    final profile = _profile;
    if (profile == null) {
      return;
    }
    await ref
        .read(databaseProvider)
        .userProfileDao
        .updateUserProfile(
          profile.copyWith(targetDate: drift.Value(_targetDate)),
        );
    if (mounted) {
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (_loading) {
      return const Scaffold(body: PageLoadingPlaceholder());
    }
    return Scaffold(
      appBar: AppBar(title: Text(l10n.goals)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(l10n.goalsSettingsDescription),
          const SizedBox(height: 20),
          ListTile(
            leading: const Icon(Icons.flag_outlined),
            title: Text(
              _targetDate == null
                  ? l10n.noTargetDate
                  : '${_targetDate!.day}/${_targetDate!.month}/${_targetDate!.year}',
            ),
            subtitle: Text(l10n.tapToChange),
            onTap: _pickDate,
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _profile == null ? null : _save,
            child: Text(l10n.saveGoal),
          ),
        ],
      ),
    );
  }
}

class PreferencesSettingsPage extends ConsumerStatefulWidget {
  const PreferencesSettingsPage({super.key});
  @override
  ConsumerState<PreferencesSettingsPage> createState() =>
      _PreferencesSettingsPageState();
}

class _PreferencesSettingsPageState
    extends ConsumerState<PreferencesSettingsPage> {
  AppSetting? _settings;
  bool _loading = true;
  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final settings = await ref
        .read(databaseProvider)
        .appSettingsDao
        .getSettings();
    if (mounted) {
      setState(() {
        _settings = settings;
        _loading = false;
      });
    }
  }

  Future<void> _save({bool? reminders, bool? notifications, int? time}) async {
    final current = _settings;
    final values = (
      reminders: reminders ?? current?.remindersEnabled ?? false,
      notifications: notifications ?? current?.notificationsEnabled ?? true,
      time: time ?? current?.reminderTimeMinutes ?? 20 * 60,
    );
    await ref
        .read(databaseProvider)
        .appSettingsDao
        .saveSettings(
          remindersEnabled: values.reminders,
          notificationsEnabled: values.notifications,
          reminderTimeMinutes: values.time,
        );
    await PlanNotificationService.instance.sync(ref.read(databaseProvider));
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (_loading) {
      return Scaffold(
        appBar: AppBar(),
        body: const PageLoadingPlaceholder(showHeader: false),
      );
    }
    final settings = _settings;
    final minutes = settings?.reminderTimeMinutes ?? 20 * 60;
    final time = TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.remindersNotifications)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(l10n.remindersSettingsDescription),
          SwitchListTile(
            title: Text(l10n.remindersEnabled),
            value: settings?.remindersEnabled ?? false,
            onChanged: (value) => _save(reminders: value),
          ),
          SwitchListTile(
            title: Text(l10n.notificationsEnabled),
            value: settings?.notificationsEnabled ?? true,
            onChanged: (value) => _save(notifications: value),
          ),
          ListTile(
            leading: const Icon(Icons.schedule_outlined),
            title: Text(l10n.timeLabel(time.format(context))),
            enabled: settings?.remindersEnabled ?? false,
            onTap: () async {
              final selected = await showTimePicker(
                context: context,
                initialTime: time,
              );
              if (selected != null) {
                await _save(time: selected.hour * 60 + selected.minute);
              }
            },
          ),
        ],
      ),
    );
  }
}

class ThemeSettingsPage extends ConsumerWidget {
  const ThemeSettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final themeMode = ref.watch(themeProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.appearance)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(l10n.appearanceDescription),
          const SizedBox(height: 20),
          Card(
            child: RadioGroup<ThemeMode>(
              groupValue: themeMode,
              onChanged: (value) {
                if (value != null) {
                  ref.read(themeProvider.notifier).state = value;
                  ref
                      .read(databaseProvider)
                      .appSettingsDao
                      .saveThemeMode(value.name);
                }
              },
              child: Column(
                children: [
                  RadioListTile<ThemeMode>(
                    value: ThemeMode.light,
                    title: Text(l10n.lightMode),
                    secondary: const Icon(Icons.light_mode_outlined),
                  ),
                  RadioListTile<ThemeMode>(
                    value: ThemeMode.dark,
                    title: Text(l10n.darkMode),
                    secondary: const Icon(Icons.dark_mode_outlined),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class LanguageSettingsPage extends ConsumerWidget {
  const LanguageSettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final locale = ref.watch(localeProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.language)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          RadioGroup<String?>(
            groupValue: locale?.languageCode,
            onChanged: (value) => _setLocale(ref, value),
            child: Column(
              children: [
                RadioListTile<String?>(
                  value: null,
                  title: Text(l10n.systemLanguage),
                  secondary: const Icon(Icons.language_outlined),
                ),
                for (final supportedLocale in supportedLocales)
                  RadioListTile<String?>(
                    value: supportedLocale.languageCode,
                    title: Text(_languageLabel(l10n, supportedLocale)),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _setLocale(WidgetRef ref, String? localeCode) async {
    ref.read(localeProvider.notifier).state = localeCode == null
        ? null
        : Locale(localeCode);
    await ref.read(databaseProvider).appSettingsDao.saveLocaleCode(localeCode);
  }

  String _languageLabel(AppLocalizations l10n, Locale locale) {
    return switch (locale.languageCode) {
      'es' => l10n.spanish,
      'en' => l10n.english,
      'pt' => l10n.portuguese,
      'fr' => l10n.french,
      'de' => l10n.german,
      _ => locale.languageCode,
    };
  }
}

class MoreInformationPage extends StatelessWidget {
  const MoreInformationPage({super.key, required this.kind});
  final MoreInformationKind kind;
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final content = switch (kind) {
      MoreInformationKind.security => (
        l10n.security,
        Icons.lock_outline,
        [l10n.securityText1, l10n.securityText2],
      ),
      MoreInformationKind.help => (
        l10n.helpSupport,
        Icons.help_outline,
        [l10n.helpText1, l10n.helpText2, l10n.helpText3],
      ),
      MoreInformationKind.about => (
        l10n.about,
        Icons.info_outline,
        [l10n.aboutText1, l10n.version],
      ),
    };
    return Scaffold(
      appBar: AppBar(title: Text(content.$1)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Icon(
            content.$2,
            size: 48,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(height: 20),
          for (final paragraph in content.$3)
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Text(
                paragraph,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
        ],
      ),
    );
  }
}

enum MoreInformationKind { security, help, about }

class _NumberField extends StatelessWidget {
  const _NumberField({
    required this.controller,
    required this.label,
    this.decimal = false,
  });
  final TextEditingController controller;
  final String label;
  final bool decimal;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: TextField(
      controller: controller,
      keyboardType: TextInputType.numberWithOptions(decimal: decimal),
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
    ),
  );
}

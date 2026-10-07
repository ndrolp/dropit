import 'package:dropit/app/locale.dart';
import 'package:dropit/core/components/page_loading_placeholder.dart';
import 'package:dropit/database/database.dart';
import 'package:dropit/app/theme.dart';
import 'package:dropit/core/services/plan_notification_service.dart';
import 'package:dropit/l10n/app_localizations.dart';
import 'package:drift/drift.dart' as drift;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProfileSettingsPage extends ConsumerStatefulWidget {
  const ProfileSettingsPage({super.key, required this.title});
  final String title;

  @override
  ConsumerState<ProfileSettingsPage> createState() =>
      _ProfileSettingsPageState();
}

class _ProfileSettingsPageState extends ConsumerState<ProfileSettingsPage> {
  final _cigarettes = TextEditingController();
  final _price = TextEditingController();
  final _perPack = TextEditingController();
  final _firstCigarette = TextEditingController();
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
      _firstCigarette.text = profile?.firstCigarreteMinutes.toString() ?? '';
      _loading = false;
    });
  }

  Future<void> _save() async {
    final cigarettes = int.tryParse(_cigarettes.text.trim());
    final price = double.tryParse(_price.text.trim());
    final perPack = int.tryParse(_perPack.text.trim());
    final first = int.tryParse(_firstCigarette.text.trim());
    if (cigarettes == null ||
        cigarettes <= 0 ||
        price == null ||
        price < 0 ||
        perPack == null ||
        perPack <= 0 ||
        first == null ||
        first < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Introduce valores válidos.')),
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
            cigarettesPerPack: drift.Value(perPack),
            firstCigarreteMinutes: drift.Value(first),
          ),
        );
      } else {
        await database.userProfileDao.updateUserProfile(
          profile.copyWith(
            cigarettesPerDay: cigarettes,
            pricePerPack: price,
            cigarettesPerPack: perPack,
            firstCigarreteMinutes: first,
          ),
        );
      }
      if (mounted) {
        Navigator.pop(context, true);
      }
    } on Exception catch (error, stackTrace) {
      debugPrint('Error saving profile settings: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No se pudo guardar el perfil.')),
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
    _firstCigarette.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.title)),
        body: const PageLoadingPlaceholder(showHeader: false),
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Actualiza los datos que usa tu plan y el cálculo de ahorro.',
          ),
          const SizedBox(height: 20),
          _NumberField(controller: _cigarettes, label: 'Cigarrillos al día'),
          _NumberField(
            controller: _price,
            label: 'Precio por paquete',
            decimal: true,
          ),
          _NumberField(controller: _perPack, label: 'Cigarrillos por paquete'),
          _NumberField(
            controller: _firstCigarette,
            label: 'Minutos hasta el primer cigarrillo',
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _saving ? null : _save,
            child: Text(_saving ? 'Guardando...' : 'Guardar cambios'),
          ),
        ],
      ),
    );
  }
}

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
    if (_loading) {
      return const Scaffold(body: PageLoadingPlaceholder());
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Objetivos')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Define la fecha hacia la que quieres avanzar.'),
          const SizedBox(height: 20),
          ListTile(
            leading: const Icon(Icons.flag_outlined),
            title: Text(
              _targetDate == null
                  ? 'Sin fecha objetivo'
                  : '${_targetDate!.day}/${_targetDate!.month}/${_targetDate!.year}',
            ),
            subtitle: const Text('Toca para cambiarla'),
            onTap: _pickDate,
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _profile == null ? null : _save,
            child: const Text('Guardar objetivo'),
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
    await PlanNotificationService.instance.syncPlanNotifications(
      ref.read(databaseProvider),
    );
    await _load();
  }

  @override
  Widget build(BuildContext context) {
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
      appBar: AppBar(title: const Text('Recordatorios y notificaciones')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Guarda tus preferencias. Las notificaciones del sistema se configurarán más adelante.',
          ),
          SwitchListTile(
            title: const Text('Recordatorios activados'),
            value: settings?.remindersEnabled ?? false,
            onChanged: (value) => _save(reminders: value),
          ),
          SwitchListTile(
            title: const Text('Notificaciones activadas'),
            value: settings?.notificationsEnabled ?? true,
            onChanged: (value) => _save(notifications: value),
          ),
          ListTile(
            leading: const Icon(Icons.schedule_outlined),
            title: Text('Hora: ${time.format(context)}'),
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
    final locale = ref.watch(localeProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.appearance)),
      body: ListView(
        padding: const EdgeInsets.all(20),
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
          const SizedBox(height: 24),
          Text(l10n.language, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Card(
            child: RadioGroup<String?>(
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
    final content = switch (kind) {
      MoreInformationKind.security => (
        'Seguridad',
        Icons.lock_outline,
        [
          'Tus datos se guardan localmente en este dispositivo.',
          'La aplicación no envía tus registros a un servidor.',
        ],
      ),
      MoreInformationKind.help => (
        'Ayuda y soporte',
        Icons.help_outline,
        [
          'Registra cigarrillos y antojos desde el botón Añadir.',
          'Consulta el plan para marcar cada cigarrillo como fumado u omitido.',
          'Usa Registros para revisar tu evolución.',
        ],
      ),
      MoreInformationKind.about => (
        'Acerca de',
        Icons.info_outline,
        [
          'DropIt te ayuda a reducir el consumo de tabaco paso a paso.',
          'Versión 1.0.0',
        ],
      ),
    };
    return Scaffold(
      appBar: AppBar(title: Text(content.$1)),
      body: ListView(
        padding: const EdgeInsets.all(20),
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

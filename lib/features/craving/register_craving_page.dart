import 'package:dropit/app/router_destinations.dart';
import 'package:dropit/database/database.dart';
import 'package:drift/drift.dart' as drift;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:dropit/l10n/app_localizations.dart';

class RegisterCravingPage extends ConsumerStatefulWidget {
  const RegisterCravingPage({super.key});

  @override
  ConsumerState<RegisterCravingPage> createState() =>
      _RegisterCravingPageState();
}

class _RegisterCravingPageState extends ConsumerState<RegisterCravingPage> {
  DateTime _selectedDateTime = DateTime.now();
  double _intensity = 5;
  String? _selectedTrigger;
  bool _resolved = false;
  bool _saving = false;

  static const _triggers = <String>[
    'Después de comer',
    'Estrés',
    'Aburrimiento',
    'Situación social',
    'Café',
    'Alcohol',
    'Trabajo',
    'Hábito',
    'Otro',
  ];

  String get _returnRoute {
    final route = GoRouterState.of(context).uri.queryParameters['returnTo'];
    if (route == Routes.plan ||
        route == Routes.records ||
        route == Routes.more ||
        route == Routes.dashboard) {
      return route!;
    }
    return Routes.dashboard;
  }

  void _leaveRegistration() {
    context.go(_returnRoute);
  }

  Future<void> _selectDateTime() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedDateTime,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (date == null || !mounted) {
      return;
    }

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_selectedDateTime),
    );
    if (time == null || !mounted) {
      return;
    }

    setState(() {
      _selectedDateTime = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
    });
  }

  Future<void> _save() async {
    if (_saving) {
      return;
    }
    if (_selectedDateTime.isAfter(DateTime.now())) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.futureCravingError),
        ),
      );
      return;
    }

    setState(() {
      _saving = true;
    });

    try {
      await ref
          .read(databaseProvider)
          .cravingEventsDao
          .insertCravingEvent(
            CravingEventCompanion(
              timestamp: drift.Value(_selectedDateTime),
              intensity: drift.Value(_intensity.round()),
              trigger: drift.Value(_selectedTrigger ?? ''),
              resolved: drift.Value(_resolved),
            ),
          );

      if (mounted) {
        _leaveRegistration();
      }
    } on Exception catch (error, stackTrace) {
      debugPrint('Error saving craving event: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.saveCravingError),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _saving = false;
        });
      }
    }
  }

  String _formatDateTime(DateTime dateTime) {
    final today = DateTime.now();
    final isToday =
        dateTime.year == today.year &&
        dateTime.month == today.month &&
        dateTime.day == today.day;
    final material = MaterialLocalizations.of(context);
    final time = material.formatTimeOfDay(TimeOfDay.fromDateTime(dateTime));
    return isToday
        ? AppLocalizations.of(context)!.todayAt(time)
        : '${material.formatMediumDate(dateTime)} · $time';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          _leaveRegistration();
        }
      },
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.registerCraving), centerTitle: true),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.tertiaryContainer,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    Icons.local_fire_department_outlined,
                    color: theme.colorScheme.onTertiaryContainer,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.registerCraving,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  l10n.registerCravingDescription,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 28),
                Text(
                  l10n.whenDidYouFeelIt,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                _SettingsTile(
                  icon: Icons.schedule_rounded,
                  title: _formatDateTime(_selectedDateTime),
                  subtitle: l10n.tapToChange,
                  onTap: _selectDateTime,
                ),
                const SizedBox(height: 28),
                Text(
                  l10n.intensity(_intensity.round()),
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Slider(
                  value: _intensity,
                  min: 1,
                  max: 10,
                  divisions: 9,
                  label: _intensity.round().toString(),
                  onChanged: (value) {
                    setState(() {
                      _intensity = value;
                    });
                  },
                ),
                const SizedBox(height: 20),
                Text(
                  l10n.whatTriggeredIt,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  initialValue: _selectedTrigger,
                  isExpanded: true,
                  decoration: InputDecoration(
                    hintText: l10n.selectTrigger,
                    prefixIcon: const Icon(
                      Icons.local_fire_department_outlined,
                    ),
                  ),
                  items: _triggers
                      .map(
                        (trigger) => DropdownMenuItem(
                          value: trigger,
                          child: Text(_localizedTrigger(l10n, trigger)),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedTrigger = value;
                    });
                  },
                ),
                const SizedBox(height: 28),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.resolvedCraving),
                  subtitle: Text(l10n.resolvedCravingDescription),
                  value: _resolved,
                  onChanged: (value) {
                    setState(() {
                      _resolved = value;
                    });
                  },
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: FilledButton.icon(
                    onPressed: _saving ? null : _save,
                    icon: _saving
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.check_rounded),
                    label: Text(
                      _saving ? l10n.saving : l10n.saveCraving,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _localizedTrigger(AppLocalizations l10n, String trigger) =>
      switch (trigger) {
        'Después de comer' => l10n.afterMeal,
        'Estrés' => l10n.stress,
        'Aburrimiento' => l10n.boredom,
        'Situación social' => l10n.socialSituation,
        'Café' => l10n.coffee,
        'Alcohol' => l10n.alcohol,
        'Trabajo' => l10n.work,
        'Hábito' => l10n.habit,
        _ => l10n.other,
      };
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Material(
      color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: colorScheme.primary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: colorScheme.primary),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded),
            ],
          ),
        ),
      ),
    );
  }
}
